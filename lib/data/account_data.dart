import 'package:supa_ledger/models/account_category.dart';

final List<AccountModel> accounts = [
    AccountModel(
    code: '1010',
    name: 'M-Pesa Till / Paybill Operating',
    description: 'Safaricom Till #839210 • Store Main',
    subcategory: 'Cash & Cash Equivalent',
    normal: 'Debit',
    balance: 680000.00,
    status: 'Daraja Synced (Live)',
    statusType: 'live',
  ),
    AccountModel(
      code: '1020',
      name: 'Equity Bank Operating Account',
      description: 'A/C 0180293847291 • Corporate Branch',
      subcategory: 'Bank Accounts',
      normal: 'Debit',
      balance: 1450000,
      status: 'KEPSS / API Connected',
      statusType: 'bank',
    ),
    AccountModel(
      code: '1030',
      name: 'Accounts Receivable / Debtors',
      description: 'B2B Trade Invoices Pending KRA eTIMS',
      subcategory: 'Receivables',
      normal: 'Debit',
      balance: 320000,
      status: '',
      statusType: 'none',
    ),
    AccountModel(
      code: '1040',
      name: 'Inventory / Stock on Hand',
      description: 'Audited Physical Valuation Nov 2024',
      subcategory: 'Current Inventory',
      normal: 'Debit',
      balance: 400000,
      status: '',
      statusType: 'none',
    ),
  ];

  

// Keep your existing accounts list here.
// Each subcategory receives only its own account rows.

final List<AccountCategoryData> accountCategories = [
  AccountCategoryData(
    accountNumber: 1,
    categoryCodeRange: '1000 - 1999',
    categoryTitle: 'ASSETS',
    categoryTotal: 3250000,
    normal: 'DR',
    subcategories: [
      AccountSubcategoryData(
        subCategoryCode: '1000',
        subCategoryTitle:
            'Current Assets (Cash, Liquid, Receivables, Inventory)',
        normal: 'DR',
        subTotal: 2850000,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 1000 && code < 1050;
        }).toList(),
      ),

      AccountSubcategoryData(
        subCategoryCode: '1500',
        subCategoryTitle: 'Non-current Assets',
        normal: 'DR',
        subTotal: 400000,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 1500 && code < 2000;
        }).toList(),
      ),
    ],
  ),

  AccountCategoryData(
    accountNumber: 2,
    categoryCodeRange: '2000 - 2999',
    categoryTitle: 'LIABILITIES',
    categoryTotal: 850000,
    normal: 'CR',
    subcategories: [
      AccountSubcategoryData(
        subCategoryCode: '2000',
        subCategoryTitle: 'Current Liabilities',
        normal: 'CR',
        subTotal: 550000,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 2000 && code < 2500;
        }).toList(),
      ),

      AccountSubcategoryData(
        subCategoryCode: '2500',
        subCategoryTitle: 'Non-current Liabilities',
        normal: 'CR',
        subTotal: 300000,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 2500 && code < 3000;
        }).toList(),
      ),
    ],
  ),

  AccountCategoryData(
    accountNumber: 3,
    categoryCodeRange: '3000 - 3999',
    categoryTitle: 'EQUITY',
    categoryTotal: 1200000,
    normal: 'CR',
    subcategories: [
      AccountSubcategoryData(
        subCategoryCode: '3000',
        subCategoryTitle: 'Capital and Retained Earnings',
        normal: 'CR',
        subTotal: 1200000,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 3000 && code < 4000;
        }).toList(),
      ),
    ],
  ),

  AccountCategoryData(
    accountNumber: 4,
    categoryCodeRange: '4000 - 4999',
    categoryTitle: 'REVENUE',
    categoryTotal: 0,
    normal: 'CR',
    subcategories: [
      AccountSubcategoryData(
        subCategoryCode: '4000',
        subCategoryTitle: 'Operating Revenue',
        normal: 'CR',
        subTotal: 0,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 4000 && code < 5000;
        }).toList(),
      ),
    ],
  ),

  AccountCategoryData(
    accountNumber: 5,
    categoryCodeRange: '5000 - 5999',
    categoryTitle: 'EXPENSES',
    categoryTotal: 0,
    normal: 'DR',
    subcategories: [
      AccountSubcategoryData(
        subCategoryCode: '5000',
        subCategoryTitle: 'Operating Expenses',
        normal: 'DR',
        subTotal: 0,
        accounts: accounts.where((account) {
          final code = int.tryParse(
            account.code.toString(),
          );
          return code != null && code >= 5000 && code < 6000;
        }).toList(),
      ),
    ],
  ),
];
