using ZAPI_SALES_ORDER_SRV from './external/ZAPI_SALES_ORDER_SRV.cds';
using {ust.salesorder as so} from '../db/schema';

service ZAPI_SALES_ORDER_SRVSampleService {
    entity A_SalesOrder as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder
    {        key SalesOrder, SalesOrderType, SalesOrganization, DistributionChannel, OrganizationDivision, SoldToParty, PurchaseOrderByCustomer, to_Item }
    actions {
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
    entity A_SalesOrderItem as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrderItem
    {        key SalesOrder, key SalesOrderItem, HigherLevelItem, HigherLevelItemUsage, SalesOrderItemCategory, SalesOrderItemText, PurchaseOrderByCustomer, PurchaseOrderByShipToParty }

    @(odata.draft.enabled)
    entity SalesOrderApproval as projection on so.SalesOrderApproval
;
}


