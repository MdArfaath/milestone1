
const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    const { SalesOrderApproval } = this.entities;
    const ext = await cds.connect.to('ZAPI_SALES_ORDER_SRV');
    
    this.on('READ', SalesOrderApproval, async (req, next) => {
        if (!req.user.is('Manager')) {
            if(req.user.id) {
                req.query.where({createdBy : req.user.id});
            }
        }

        const orders = await next();
        if (!orders) return orders;

    await Promise.all(
      (Array.isArray(orders) ? orders : [orders])
        .map(async o =>
          o.salesOrderId &&
          (o.salesOrder = await ext
            .run(
              SELECT.one
                .from('ZAPI_SALES_ORDER_SRV.A_SalesOrder')
                .where({ SalesOrder: o.salesOrderId })
            )
            .catch(e => console.error(e)))
        )
    );
    return orders;
    });

    this.before('CREATE', SalesOrderApproval, async (req) => {
    req.data.createdBy = req.user.id;
    req.data.status = req.data.status || 'PENDING';
    });


  this.on('approveSalesOrder', SalesOrderApproval, async (req) => {
    const { ID } = req.params[0];
    if (!req.user.is('Manager')) {
      req.reject(403, 'Only managers can accept orders');
    }
    const order = await SELECT.one.from(SalesOrderApproval).where({ ID });
    
    if (!order) {
      req.reject(404, 'Order not found');
    }

    if (order.status === 'ACCEPTED') {
      req.reject(400, 'Order is already accepted');
    }


    await UPDATE(SalesOrderApproval)
      .set({ status: 'ACCEPTED' })
      .where({ ID });

    try {
      const postResult = await postOrderToExternalSystem(order, ext);
      console.log('Order posted to external system:', postResult);
      
      if (postResult && postResult.SalesOrder) {
        await UPDATE(SalesOrderApproval)
          .set({ salesOrderId: postResult.SalesOrder })
          .where({ ID });
      }
    } catch (error) {
      console.error('Failed to post order to external system:', error);
      await UPDATE(SalesOrderApproval)
        .set({ status: 'PENDING' })
        .where({ ID });
      req.reject(500, 'Failed to post order to external system: ' + error.message);
    }

    return SELECT.one.from(SalesOrderApproval).where({ ID });
  });


    this.on('rejectSalesOrder', SalesOrderApproval, async (req) => {
    const { ID } = req.params[0];

    if (!req.user.is('Manager')) {
      req.reject(403, 'Only managers can reject orders');
    }

    const order = await SELECT.one.from(SalesOrderApproval).where({ ID });
    
    if (!order) {
      req.reject(404, 'Order not found');
    }

    if (order.status === 'REJECTED') {
      req.reject(400, 'Order is already rejected');
    }

    await UPDATE(SalesOrderApproval)
      .set({ status: 'REJECTED' })
      .where({ ID });
    console.log('Order rejected - not posted to external system');

    return SELECT.one.from(SalesOrderApproval).where({ ID });
  });


  async function postOrderToExternalSystem(order, extService) {
    const payload = {
      SalesOrderType: 'OR',
      SalesOrganization: '1010',
      DistributionChannel: '10', 
      OrganizationDivision: '00', 
      SoldToParty: order.customer_ID || order.customer,
      PurchaseOrderByCustomer: order.orderNo,
    };

    
    const result = await extService.run(
      INSERT.into('ZAPI_SALES_ORDER_SRV.A_SalesOrder').entries(payload)
    );

    return result;
  }

});