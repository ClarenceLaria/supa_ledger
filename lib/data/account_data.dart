import 'package:supa_ledger/models/account_category.dart';

const accounts = [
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