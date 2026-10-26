import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';

class AccountSubtypeSeeder {
  AccountSubtypeSeeder(this._database);

  final AppDatabase _database;

  Future<void> clearSeededData() async {
    await _database.transaction(() async {
      await _database.delete(_database.accountSubtypes).go();
    });
  }

  Future<void> seed() async {
    await _database.transaction(() async {
      final accountTypes = await _database.select(_database.accountTypes).get();

      if (accountTypes.isEmpty) {
        throw StateError(
          'Account types must be seeded before account subtypes.',
        );
      }

      final typesByName = {
        for (final type in accountTypes) type.name.trim().toLowerCase(): type,
      };

      final subtypes =
          <
            ({
              String parentType,
              String name,
              int codeStart,
              int codeEnd,
              String? normalBalance,
              String? description,
            })
          >[
            (
              parentType: 'Assets',
              name: 'Current Assets',
              codeStart: 1000,
              codeEnd: 1199,
              normalBalance: 'Debit',
              description:
                  'Cash, bank balances, receivables and other short-term assets.',
            ),
            (
              parentType: 'Assets',
              name: 'Inventory',
              codeStart: 1200,
              codeEnd: 1299,
              normalBalance: 'Debit',
              description: 'Goods and materials held for sale or production.',
            ),
            (
              parentType: 'Assets',
              name: 'Property, Plant and Equipment',
              codeStart: 1300,
              codeEnd: 1499,
              normalBalance: 'Debit',
              description: 'Tangible long-term operating assets.',
            ),
            (
              parentType: 'Assets',
              name: 'Intangible Assets',
              codeStart: 1500,
              codeEnd: 1599,
              normalBalance: 'Debit',
              description:
                  'Software, licences, patents and other identifiable intangible assets.',
            ),
            (
              parentType: 'Assets',
              name: 'Long-Term Investments',
              codeStart: 1600,
              codeEnd: 1699,
              normalBalance: 'Debit',
              description: 'Investments held beyond the short term.',
            ),
            (
              parentType: 'Assets',
              name: 'Accumulated Depreciation and Impairment',
              codeStart: 1700,
              codeEnd: 1799,
              normalBalance: 'Credit',
              description:
                  'Contra-asset balances that reduce the carrying value of assets.',
            ),
            (
              parentType: 'Assets',
              name: 'Other Assets',
              codeStart: 1800,
              codeEnd: 1999,
              normalBalance: 'Debit',
              description:
                  'Other assets not classified in the preceding groups.',
            ),

            // LIABILITIES: 2000–2999
            (
              parentType: 'Liabilities',
              name: 'Current Liabilities',
              codeStart: 2000,
              codeEnd: 2199,
              normalBalance: 'Credit',
              description: 'Obligations normally settled within twelve months.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Trade and Other Payables',
              codeStart: 2200,
              codeEnd: 2299,
              normalBalance: 'Credit',
              description: 'Supplier balances and other amounts payable.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Long-Term Borrowings',
              codeStart: 2300,
              codeEnd: 2499,
              normalBalance: 'Credit',
              description: 'Loans and borrowings due beyond the short term.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Lease Liabilities',
              codeStart: 2500,
              codeEnd: 2599,
              normalBalance: 'Credit',
              description:
                  'Outstanding obligations arising from lease agreements.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Provisions',
              codeStart: 2600,
              codeEnd: 2699,
              normalBalance: 'Credit',
              description:
                  'Recognised obligations with uncertain timing or amount.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Deferred Tax Liabilities',
              codeStart: 2700,
              codeEnd: 2799,
              normalBalance: 'Credit',
              description:
                  'Tax liabilities arising from temporary differences.',
            ),
            (
              parentType: 'Liabilities',
              name: 'Other Liabilities',
              codeStart: 2800,
              codeEnd: 2999,
              normalBalance: 'Credit',
              description: 'Other recognised obligations.',
            ),

            // Owners Equity: 3000–3999
            (
              parentType: 'Owners Equity',
              name: 'Owner Capital and Share Capital',
              codeStart: 3000,
              codeEnd: 3199,
              normalBalance: 'Credit',
              description: 'Capital contributed by owners or shareholders.',
            ),
            (
              parentType: 'Owners Equity',
              name: 'Retained Earnings',
              codeStart: 3200,
              codeEnd: 3399,
              normalBalance: 'Credit',
              description:
                  'Accumulated profits or losses retained in the business.',
            ),
            (
              parentType: 'Owners Equity',
              name: 'Reserves',
              codeStart: 3400,
              codeEnd: 3599,
              normalBalance: 'Credit',
              description:
                  'Appropriated or other recognised Owners Equity reserves.',
            ),
            (
              parentType: 'Owners Equity',
              name: 'Drawings and Distributions',
              codeStart: 3600,
              codeEnd: 3799,
              normalBalance: 'Debit',
              description:
                  'Owner withdrawals or distributions that reduce Owners Equity.',
            ),
            (
              parentType: 'Owners Equity',
              name: 'Opening Balance Owners Equity',
              codeStart: 3800,
              codeEnd: 3899,
              normalBalance: 'Credit',
              description:
                  'Temporary Owners Equity account used during initial balance setup.',
            ),
            (
              parentType: 'Owners Equity',
              name: 'Other Owners Equity',
              codeStart: 3900,
              codeEnd: 3999,
              normalBalance: 'Credit',
              description: 'Other Owners Equity accounts.',
            ),

            // Income/ Revenue: 4000–4999
            (
              parentType: 'Income/ Revenue',
              name: 'Sales Revenue',
              codeStart: 4000,
              codeEnd: 4199,
              normalBalance: 'Credit',
              description: 'Revenue from the sale of goods.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Service Revenue',
              codeStart: 4200,
              codeEnd: 4299,
              normalBalance: 'Credit',
              description: 'Revenue from services rendered.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Other Operating Income/ Revenue',
              codeStart: 4300,
              codeEnd: 4399,
              normalBalance: 'Credit',
              description:
                  'Other Income/ Revenue from normal business operations.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Interest and Investment Income/ Revenue',
              codeStart: 4400,
              codeEnd: 4499,
              normalBalance: 'Credit',
              description: 'Interest earned and investment returns.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Other Non-Operating Income/ Revenue',
              codeStart: 4500,
              codeEnd: 4699,
              normalBalance: 'Credit',
              description:
                  'Income/ Revenue earned outside core operating activities.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Gains on Disposal of Assets',
              codeStart: 4700,
              codeEnd: 4799,
              normalBalance: 'Credit',
              description: 'Gains arising from the disposal of assets.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Sales Returns and Allowances',
              codeStart: 4800,
              codeEnd: 4899,
              normalBalance: 'Debit',
              description: 'Contra-revenue balances that reduce sales revenue.',
            ),
            (
              parentType: 'Income/ Revenue',
              name: 'Other Contra-Revenue',
              codeStart: 4900,
              codeEnd: 4999,
              normalBalance: 'Debit',
              description: 'Discounts and other deductions from revenue.',
            ),

            // EXPENSES: 5000–5999
            (
              parentType: 'Expenses',
              name: 'Cost of Sales',
              codeStart: 5000,
              codeEnd: 5099,
              normalBalance: 'Debit',
              description:
                  'Direct costs attributable to goods or services sold.',
            ),
            (
              parentType: 'Expenses',
              name: 'Inventory and Purchases Expenses',
              codeStart: 5100,
              codeEnd: 5199,
              normalBalance: 'Debit',
              description:
                  'Purchases and inventory-related costs recognised as expenses.',
            ),
            (
              parentType: 'Expenses',
              name: 'Employee Expenses',
              codeStart: 5200,
              codeEnd: 5299,
              normalBalance: 'Debit',
              description:
                  'Salaries, wages, benefits and related employment costs.',
            ),
            (
              parentType: 'Expenses',
              name: 'Administrative Expenses',
              codeStart: 5300,
              codeEnd: 5399,
              normalBalance: 'Debit',
              description: 'General office and administrative operating costs.',
            ),
            (
              parentType: 'Expenses',
              name: 'Selling and Marketing Expenses',
              codeStart: 5400,
              codeEnd: 5499,
              normalBalance: 'Debit',
              description: 'Advertising, promotion and selling costs.',
            ),
            (
              parentType: 'Expenses',
              name: 'Depreciation and Amortisation',
              codeStart: 5500,
              codeEnd: 5599,
              normalBalance: 'Debit',
              description:
                  'Periodic depreciation of tangible and amortisation of intangible assets.',
            ),
            (
              parentType: 'Expenses',
              name: 'Finance Costs',
              codeStart: 5600,
              codeEnd: 5699,
              normalBalance: 'Debit',
              description: 'Interest and other borrowing-related costs.',
            ),
            (
              parentType: 'Expenses',
              name: 'Repairs and Maintenance',
              codeStart: 5700,
              codeEnd: 5799,
              normalBalance: 'Debit',
              description:
                  'Costs of maintaining business assets and equipment.',
            ),
            (
              parentType: 'Expenses',
              name: 'Tax Expenses',
              codeStart: 5800,
              codeEnd: 5899,
              normalBalance: 'Debit',
              description:
                  'Income/ Revenue tax and other recognised tax expenses.',
            ),
            (
              parentType: 'Expenses',
              name: 'Other Expenses',
              codeStart: 5900,
              codeEnd: 5999,
              normalBalance: 'Debit',
              description:
                  'Other recognised operating and non-operating expenses.',
            ),
          ];

      for (final subtype in subtypes) {
        final parent = typesByName[subtype.parentType.trim().toLowerCase()];

        if (parent == null) {
          throw StateError(
            'Account type "${subtype.parentType}" was not found.',
          );
        }

        final existing =
            await (_database.select(_database.accountSubtypes)..where(
                  (row) =>
                      row.accountTypeId.equals(parent.id) &
                      row.name.equals(subtype.name),
                ))
                .getSingleOrNull();

        if (existing != null) continue;

        await _database
            .into(_database.accountSubtypes)
            .insert(
              AccountSubtypesCompanion.insert(
                accountTypeId: parent.id,
                name: subtype.name,
                codeStart: subtype.codeStart,
                codeEnd: subtype.codeEnd,
                normalBalance: Value(subtype.normalBalance),
                description: Value(subtype.description),
              ),
            );
      }
    });
  }
}
