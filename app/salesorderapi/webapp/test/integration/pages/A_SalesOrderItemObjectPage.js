sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'salesord.salesorderapi',
            componentId: 'A_SalesOrderItemObjectPage',
            contextPath: '/A_SalesOrder/to_Item'
        },
        CustomPageDefinitions
    );
});