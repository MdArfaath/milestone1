sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'salesord.salesorderapi',
            componentId: 'A_SalesOrderObjectPage',
            contextPath: '/A_SalesOrder'
        },
        CustomPageDefinitions
    );
});