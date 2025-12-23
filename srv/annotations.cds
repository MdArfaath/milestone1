
using ZAPI_SALES_ORDER_SRVSampleService from '../app/services';

annotate ZAPI_SALES_ORDER_SRVSampleService.A_SalesOrder with @UI.LineItem: [
  { $Type: 'UI.DataField', Value: SalesOrder, Label: 'SalesOrder' },
  { $Type: 'UI.DataField', Value: SalesOrderType, Label: 'SalesOrderType' },
  { $Type: 'UI.DataField', Value: SalesOrganization, Label: 'SalesOrganization' },
  { $Type: 'UI.DataField', Value: DistributionChannel, Label: 'DistributionChannel' },
  { $Type: 'UI.DataField', Value: OrganizationDivision, Label: 'Organization…' },

  {
    $Type: 'UI.DataFieldForAction',
    Action: 'ZAPI_SALES_ORDER_SRVSampleService.A_SalesOrder/approveSalesOrder',
    Label: 'Accept',
    InvocationGrouping: #Isolated 
  },
  {
    $Type: 'UI.DataFieldForAction',
    Action: 'ZAPI_SALES_ORDER_SRVSampleService.A_SalesOrder/rejectSalesOrder',
    Label: 'Reject',
    InvocationGrouping: #Isolated
  },

 
  { $Type: 'UI.DataField', Value: SoldToParty, Label: 'SoldToParty' },
  { $Type: 'UI.DataField', Value: PurchaseOrderByCustomer, Label: 'PO by Cust' }
];
