namespace ust.salesorder;

using {Currency, cuid, managed} from '@sap/cds/common';


type approvalStatus : String enum {Pending; Approved; Rejected}

entity SalesOrderApproval: managed {
    key ID : UUID;
    salesOrderId : Integer;
    salesOrg : String(10);
    soldToParty : Integer;
    netValue : Integer;
    Currency : Currency;
    approvalStatus : approvalStatus;
    approverComment : String(255);
}

