namespace contractManagement;
using { cuid, Currency } from '@sap/cds/common';

entity Suppliers : cuid {
  name: String(100);
  contactEmail: String(100);
  contactPhone: String(20);
  status: String(20);
  registrationNumber: String(50);
  address: String(200);
}

@assert.unique: { contractNumber: [contractNumber] }
entity PurchaseContracts : cuid {
  contractNumber: String(20) @mandatory;
  title: String(100);
  startDate: Date;
  endDate: Date;
  status: String(20);
  contractTerms: String(500);
  supplier: Association to Suppliers;
}

entity ContractBudgets : cuid {
  targetAmount: Decimal(15,2);
  Currency: Currency;
  spentAmount: Decimal(15,2);
  budgetStatus: String(20);
  utilizationPercentage: Decimal(5,2) = ((spentAmount / targetAmount) * 100) stored;
  contract: Association to PurchaseContracts;
}

