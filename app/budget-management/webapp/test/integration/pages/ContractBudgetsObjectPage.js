sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'contractmanagement.budgetmanagement.budgetmanagement',
            componentId: 'ContractBudgetsObjectPage',
            contextPath: '/ContractBudgets'
        },
        CustomPageDefinitions
    );
});