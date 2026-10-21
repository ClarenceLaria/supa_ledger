
class AccountCategory {
  final String codeRange;
  final String name;
  final String normalBalance;
  final List<String> examples;
  final List<AccountSubType> subTypes;

  const AccountCategory({
    required this.codeRange,
    required this.name,
    required this.normalBalance,
    required this.examples,
    this.subTypes = const [],
  });
}

class AccountSubType {
  final String codeRange;
  final String name;
  final List<String> examples;

  const AccountSubType({
    required this.codeRange,
    required this.name,
    required this.examples,
  });
}

const List<AccountCategory> accountCategories = [
  // ASSETS
  AccountCategory(
    codeRange: '1000 - 1999',
    name: 'Assets',
    normalBalance: 'DR DEBIT',
    examples: [
      'Cash',
      'Bank',
      'Debtors',
      'Property',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '1000 - 1499',
        name: 'Current Assets',
        examples: [
          'Cash',
          'Bank',
          'Debtors',
          'M-Pesa',
          'Inventory',
          'Prepaid Expenses',
          'Short-term Investments',
        ],
      ),
      AccountSubType(
        codeRange: '1500 - 1999',
        name: 'Non-Current Assets',
        examples: [
          'Equipment',
          'Plant',
          'Vehicles',
          'Property',
          'Furniture',
          'Buildings',
          'Accumulated Depreciation',
          'Intangible Assets',
        ],
      ),
    ],
  ),

  // LIABILITIES
  AccountCategory(
    codeRange: '2000 - 2999',
    name: 'Liabilities',
    normalBalance: 'CR CREDIT',
    examples: [
      'Payables',
      'Loans',
      'VAT Dues',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '2000 - 2499',
        name: 'Current Liabilities',
        examples: [
          'Trade Payables',
          'Accrued Expenses',
          'VAT Payable',
          'PAYE Payable',
          'Withholding Tax Payable',
          'Short-term Loans',
          'Customer Deposits',
        ],
      ),
      AccountSubType(
        codeRange: '2500 - 2999',
        name: 'Non-Current Liabilities',
        examples: [
          'Long-term Bank Loans',
          'Mortgage Payable',
          'Lease Liabilities',
          'Long-term Borrowings',
        ],
      ),
    ],
  ),

  // OWNER'S EQUITY
  AccountCategory(
    codeRange: '3000 - 3999',
    name: "Owner's Equity",
    normalBalance: 'CR CREDIT',
    examples: [
      'Capital',
      'Retained Earnings',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '3000 - 3299',
        name: 'Contributed Capital',
        examples: [
          'Owner Capital',
          'Share Capital',
          'Additional Capital',
        ],
      ),
      AccountSubType(
        codeRange: '3300 - 3599',
        name: 'Retained Earnings',
        examples: [
          'Accumulated Profits',
          'Prior-year Earnings',
        ],
      ),
      AccountSubType(
        codeRange: '3600 - 3899',
        name: 'Reserves',
        examples: [
          'General Reserve',
          'Revaluation Reserve',
        ],
      ),
      AccountSubType(
        codeRange: '3900 - 3999',
        name: 'Drawings & Distributions',
        examples: [
          'Owner Drawings',
          'Dividends',
        ],
      ),
    ],
  ),

  // INCOME / REVENUE
  AccountCategory(
    codeRange: '4000 - 4999',
    name: 'Income / Revenue',
    normalBalance: 'CR CREDIT',
    examples: [
      'Sales',
      'Service Fees',
      'Interest',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '4000 - 4299',
        name: 'Operating Revenue',
        examples: [
          'Product Sales',
          'Service Fees',
          'Consulting Income',
          'Installation Fees',
        ],
      ),
      AccountSubType(
        codeRange: '4300 - 4599',
        name: 'Other Income',
        examples: [
          'Interest Income',
          'Rental Income',
          'Commission Income',
          'Gain on Asset Disposal',
        ],
      ),
      AccountSubType(
        codeRange: '4600 - 4899',
        name: 'Sales Adjustments',
        examples: [
          'Sales Returns',
          'Sales Discounts',
          'Allowances Given',
        ],
      ),
      AccountSubType(
        codeRange: '4900 - 4999',
        name: 'Other Revenue',
        examples: [
          'Miscellaneous Income',
        ],
      ),
    ],
  ),

  // COST OF GOODS SOLD
  AccountCategory(
    codeRange: '5000 - 5999',
    name: 'Cost of Goods Sold',
    normalBalance: 'DR DEBIT',
    examples: [
      'Direct Raw Materials',
      'Freight',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '5000 - 5299',
        name: 'Direct Materials',
        examples: [
          'Raw Materials',
          'Production Materials',
          'Packaging Materials',
        ],
      ),
      AccountSubType(
        codeRange: '5300 - 5499',
        name: 'Direct Labour',
        examples: [
          'Production Wages',
          'Manufacturing Labour',
        ],
      ),
      AccountSubType(
        codeRange: '5500 - 5799',
        name: 'Direct Production Costs',
        examples: [
          'Factory Utilities',
          'Production Supplies',
          'Freight Inwards',
        ],
      ),
      AccountSubType(
        codeRange: '5800 - 5999',
        name: 'Inventory Adjustments',
        examples: [
          'Purchase Returns',
          'Purchase Discounts',
          'Inventory Write-offs',
        ],
      ),
    ],
  ),

  // OPERATING EXPENSES
  AccountCategory(
    codeRange: '6000 - 6999',
    name: 'Operating Expenses',
    normalBalance: 'DR DEBIT',
    examples: [
      'Rent',
      'Salaries',
      'Utilities',
      'KRA',
    ],
    subTypes: [
      AccountSubType(
        codeRange: '6000 - 6199',
        name: 'Employee Expenses',
        examples: [
          'Salaries',
          'Wages',
          'Staff Benefits',
          'Employer Pension Contributions',
        ],
      ),
      AccountSubType(
        codeRange: '6200 - 6399',
        name: 'Premises & Utilities',
        examples: [
          'Rent',
          'Electricity',
          'Water',
          'Internet',
          'Repairs & Maintenance',
        ],
      ),
      AccountSubType(
        codeRange: '6400 - 6599',
        name: 'Administrative Expenses',
        examples: [
          'Office Supplies',
          'Printing & Stationery',
          'Professional Fees',
          'Insurance',
          'Bank Charges',
        ],
      ),
      AccountSubType(
        codeRange: '6600 - 6799',
        name: 'Selling & Distribution',
        examples: [
          'Advertising',
          'Marketing',
          'Delivery Expenses',
          'Sales Commission',
        ],
      ),
      AccountSubType(
        codeRange: '6800 - 6899',
        name: 'Taxes & Licences',
        examples: [
          'Business Permits',
          'Licence Fees',
          'Non-Recoverable Taxes',
        ],
      ),
      AccountSubType(
        codeRange: '6900 - 6999',
        name: 'Depreciation & Other Expenses',
        examples: [
          'Depreciation Expense',
          'Amortisation Expense',
          'Bad Debt Expense',
          'Miscellaneous Expenses',
        ],
      ),
    ],
  ),
];
