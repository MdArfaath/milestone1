sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"salesorderapp/salesorder/test/integration/pages/SalesOrderApprovalList",
	"salesorderapp/salesorder/test/integration/pages/SalesOrderApprovalObjectPage"
], function (JourneyRunner, SalesOrderApprovalList, SalesOrderApprovalObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('salesorderapp/salesorder') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderApprovalList: SalesOrderApprovalList,
			onTheSalesOrderApprovalObjectPage: SalesOrderApprovalObjectPage
        },
        async: true
    });

    return runner;
});

