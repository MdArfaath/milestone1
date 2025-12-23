const cds = require('@sap/cds');

module.exports = async (srv) => 
{        
    // Using CDS API      
    const odata = await cds.connect.to("ZAPI_SALES_ORDER_SRV"); 
      srv.on('READ', 'A_SalesOrder', req => odata.run(req.query)); 
      srv.on('READ', 'A_SalesOrderItem', req => odata.run(req.query)); 
      srv.on('CREATE', 'A_SalesOrder', async req => {
        return odata.send({
          method: 'POST', 
          path: 'A_SalesOrder', 
          data: req.data,
          headers: { 
             'X-Requested-With': 'XMLHttpRequest'
          }
        })
      })
}