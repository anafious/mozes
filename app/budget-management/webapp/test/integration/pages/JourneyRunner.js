sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"contractmanagement/budgetmanagement/budgetmanagement/test/integration/pages/ContractBudgetsList",
	"contractmanagement/budgetmanagement/budgetmanagement/test/integration/pages/ContractBudgetsObjectPage"
], function (JourneyRunner, ContractBudgetsList, ContractBudgetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('contractmanagement/budgetmanagement/budgetmanagement') + '/test/flpSandbox.html#contractmanagementbudgetmanage-tile',
        pages: {
			onTheContractBudgetsList: ContractBudgetsList,
			onTheContractBudgetsObjectPage: ContractBudgetsObjectPage
        },
        async: true
    });

    return runner;
});

