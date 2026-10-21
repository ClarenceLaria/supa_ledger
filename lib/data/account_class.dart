class AccountCategory {
  final String codeRange;
  final String name;
  final String normalBalance;
  final List<String> examples;

  const AccountCategory({
    required this.codeRange,
    required this.name,
    required this.normalBalance,
    required this.examples,
  });
}

const List<AccountCategory> accountCategories = [
  AccountCategory(
    codeRange: '1000 - 1999',
    name: 'Assets',
    normalBalance: 'DR DEBIT',
    examples: ['Cash', 'Bank', 'Debtors', 'Property'],
  ),
  AccountCategory(
    codeRange: '2000 - 2999',
    name: 'Liabilities',
    normalBalance: 'CR CREDIT',
    examples: ['Payables', 'Loans', 'VAT Dues'],
  ),
  AccountCategory(
    codeRange: '3000 - 3999',
    name: "Owner's Equity",
    normalBalance: 'CR CREDIT',
    examples: ['Capital', 'Retained Earnings'],
  ),
  AccountCategory(
    codeRange: '4000 - 4999',
    name: 'Income / Revenue',
    normalBalance: 'CR CREDIT',
    examples: ['Sales', 'Service fees', 'Interest'],
  ),
  AccountCategory(
    codeRange: '5000 - 5999',
    name: 'Cost of Goods Sold',
    normalBalance: 'DR DEBIT',
    examples: ['Direct Raw Materials', 'Freight'],
  ),
  AccountCategory(
    codeRange: '6000 - 6999',
    name: 'Operating Expenses',
    normalBalance: 'DR DEBIT',
    examples: ['Rent', 'Salaries', 'Utilities', 'KRA'],
  ),
];