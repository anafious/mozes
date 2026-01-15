using { contractManagementSrv } from '../srv/service.cds';

annotate contractManagementSrv.Suppliers with @UI.HeaderInfo: { TypeName: 'Supplier', TypeNamePlural: 'Suppliers' };
annotate contractManagementSrv.Suppliers with @UI.DataPoint #name: {
  Value: name,
  Title: 'Supplier Name',
};
annotate contractManagementSrv.Suppliers with @UI.DataPoint #status: {
  Value: status,
  Title: 'Status',
};
annotate contractManagementSrv.Suppliers with {
  name @title: 'Supplier Name';
  contactEmail @title: 'Contact Email';
  contactPhone @title: 'Contact Phone';
  status @title: 'Status';
  registrationNumber @title: 'Registration Number';
  address @title: 'Address'
};

annotate contractManagementSrv.Suppliers with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: contactEmail },
 { $Type: 'UI.DataField', Value: contactPhone },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: registrationNumber },
 { $Type: 'UI.DataField', Value: address }
];

annotate contractManagementSrv.Suppliers with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: contactEmail },
 { $Type: 'UI.DataField', Value: contactPhone },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: registrationNumber },
 { $Type: 'UI.DataField', Value: address }
  ]
};

annotate contractManagementSrv.Suppliers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#name' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#status' }
];

annotate contractManagementSrv.Suppliers with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate contractManagementSrv.PurchaseContracts with @UI.HeaderInfo: { TypeName: 'Purchase Contract', TypeNamePlural: 'Purchase Contracts', Title: { Value: contractNumber } };
annotate contractManagementSrv.PurchaseContracts with {
  ID @UI.Hidden @Common.Text: { $value: contractNumber, ![@UI.TextArrangement]: #TextOnly }
};
annotate contractManagementSrv.PurchaseContracts with @UI.Identification: [{ Value: contractNumber }];
annotate contractManagementSrv.PurchaseContracts with {
  supplier @Common.ValueList: {
    CollectionPath: 'Suppliers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: supplier_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'name'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contactEmail'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contactPhone'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'registrationNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'address'
      },
    ],
  }
};
annotate contractManagementSrv.PurchaseContracts with @UI.DataPoint #title: {
  Value: title,
  Title: 'Contract Title',
};
annotate contractManagementSrv.PurchaseContracts with @UI.DataPoint #status: {
  Value: status,
  Title: 'Status',
};
annotate contractManagementSrv.PurchaseContracts with {
  contractNumber @title: 'Contract Number';
  title @title: 'Contract Title';
  startDate @title: 'Start Date';
  endDate @title: 'End Date';
  status @title: 'Status';
  contractTerms @title: 'Contract Terms'
};

annotate contractManagementSrv.PurchaseContracts with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: contractNumber },
 { $Type: 'UI.DataField', Value: title },
 { $Type: 'UI.DataField', Value: startDate },
 { $Type: 'UI.DataField', Value: endDate },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: contractTerms },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID }
];

annotate contractManagementSrv.PurchaseContracts with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: contractNumber },
 { $Type: 'UI.DataField', Value: title },
 { $Type: 'UI.DataField', Value: startDate },
 { $Type: 'UI.DataField', Value: endDate },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: contractTerms },
    { $Type: 'UI.DataField', Label: 'Supplier', Value: supplier_ID }
  ]
};

annotate contractManagementSrv.PurchaseContracts with {
  supplier @Common.Label: 'Supplier'
};

annotate contractManagementSrv.PurchaseContracts with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#title' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#status' }
];

annotate contractManagementSrv.PurchaseContracts with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate contractManagementSrv.PurchaseContracts with @UI.SelectionFields: [
  supplier_ID
];

annotate contractManagementSrv.ContractBudgets with @UI.HeaderInfo: { TypeName: 'Contract Budget', TypeNamePlural: 'Contract Budgets' };
annotate contractManagementSrv.ContractBudgets with {
  contract @Common.ValueList: {
    CollectionPath: 'PurchaseContracts',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: contract_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contractNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'title'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'startDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'endDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'contractTerms'
      },
    ],
  }
};
annotate contractManagementSrv.ContractBudgets with @UI.DataPoint #targetAmount: {
  Value: targetAmount,
  Title: 'Target Amount',
};
annotate contractManagementSrv.ContractBudgets with @UI.DataPoint #spentAmount: {
  Value: spentAmount,
  Title: 'Spent Amount',
};
annotate contractManagementSrv.ContractBudgets with {
  targetAmount @title: 'Target Amount';
  spentAmount @title: 'Spent Amount';
  budgetStatus @title: 'Budget Status';
  utilizationPercentage @title: 'Utilization %'
};

annotate contractManagementSrv.ContractBudgets with {
  targetAmount @Measures.ISOCurrency: Currency_code;
  spentAmount @Measures.ISOCurrency: Currency_code
};

annotate contractManagementSrv.ContractBudgets with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: targetAmount },
 { $Type: 'UI.DataField', Value: spentAmount },
 { $Type: 'UI.DataField', Value: budgetStatus },
 { $Type: 'UI.DataField', Value: utilizationPercentage },
    { $Type: 'UI.DataField', Label: 'Purchase Contract', Value: contract_ID }
];

annotate contractManagementSrv.ContractBudgets with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: targetAmount },
 { $Type: 'UI.DataField', Value: spentAmount },
 { $Type: 'UI.DataField', Value: budgetStatus },
 { $Type: 'UI.DataField', Value: utilizationPercentage },
    { $Type: 'UI.DataField', Label: 'Purchase Contract', Value: contract_ID }
  ]
};

annotate contractManagementSrv.ContractBudgets with {
  contract @Common.Text: { $value: contract.contractNumber, ![@UI.TextArrangement]: #TextOnly }
};

annotate contractManagementSrv.ContractBudgets with {
  contract @Common.Label: 'Purchase Contract'
};

annotate contractManagementSrv.ContractBudgets with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#targetAmount' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#spentAmount' }
];

annotate contractManagementSrv.ContractBudgets with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate contractManagementSrv.ContractBudgets with @UI.SelectionFields: [
  contract_ID
];

