import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';

class AccountTypeSeeder{
    AccountTypeSeeder(this._database);

    final AppDatabase _database;

    Future<void> seed () async {
      await _database.transaction(() async {
        final accountTypesToSeed = [
          AccountTypesCompanion.insert(
            codeStart: 1000,
          codeEnd: 1999,
          name: 'Assets',
          normalBalance: 'Debit',
          description: const Value(
            'Resources owned or controlled by the business.',
          ),
          ),
          AccountTypesCompanion.insert(
            codeStart: 2000,
          codeEnd: 2999,
          name: 'Liabilities',
          normalBalance: 'Credit',
          description: const Value(
            'Obligations the business owes to others.',
          ),
          ),
          AccountTypesCompanion.insert(
            codeStart: 3000,
          codeEnd: 3999,
          name: 'Owners Equity',
          normalBalance: 'Credit',
          description: const Value(
            'The owners’ residual interest in the business.',
          ),
          ),
          AccountTypesCompanion.insert(
            codeStart: 4000,
          codeEnd: 4999,
          name: 'Income/ Revenue',
          normalBalance: 'Credit',
          description: const Value(
            'Revenue earned from business activities.',
          ),
          ),
          AccountTypesCompanion.insert(
            codeStart: 5000,
          codeEnd: 5999,
          name: 'COGS',
          normalBalance: 'Debit',
          description: const Value(
            'Costs of Goods Sold',
          ),
          ),
          AccountTypesCompanion.insert(
            codeStart: 6000,
          codeEnd: 6999,
          name: 'Expenses',
          normalBalance: 'Debit',
          description: const Value(
            'Costs incurred while running the business.',
          ),
          ),
        ];

        for (final accountType in accountTypesToSeed) {
          final existing = await (_database.select(
            _database.accountTypes,
          )..where(
            (table) => table.name.equals(accountType.name.value),
          )).getSingleOrNull();

          if(existing == null) {
            await _database.into(_database.accountTypes).insert(
              accountType
            );
          }
        }
      });
    }
}