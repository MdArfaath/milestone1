using {ust.salesorder as so} from '../db/schema';
using { ZAPI_SALES_ORDER_SRV } from './external/ZAPI_SALES_ORDER_SRV';



service CatalogService @(requires: 'authenticated-user'){
   @readonly
   entity A_SalesOrder as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder {
     key SalesOrder,
     SalesOrderType,
     SalesOrganization,
     DistributionChannel,
     OrganizationDivision,
     SoldToParty,
     PurchaseOrderByCustomer
   };


   @odata.draft.enabled
   @(restrict: [
     { grant: ['READ'], to: 'Employee' },
     { grant: ['*'], to: 'Manager' }
   ])
   entity SalesOrderApproval as projection on so.SalesOrderApproval {
    key ID,
    salesOrderId,
    salesOrg,
    soldToParty,
    netValue,
    Currency,
    approvalStatus,
    createdBy,
    createdAt,
    approverComment,
    salesOrder : Association to A_SalesOrder on salesOrder.SalesOrder = salesOrderId
   } actions {
      @(
        requires: 'Manager',
        Common.SideEffects.TargetEntities: [SalesOrderApproval]
      )
      action approveSalesOrder() returns SalesOrderApproval;
      
      @(
        requires: 'Manager',
        Common.SideEffects.TargetEntities: [SalesOrderApproval]
      )
      action rejectSalesOrder() returns SalesOrderApproval;
    }
}

