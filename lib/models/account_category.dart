
class AccountCategoryData {
  final int accountNumber;
  final String categoryCodeRange;
  final String categoryTitle;
  final double categoryTotal;
  final String normal;
  final List<AccountSubcategoryData> subcategories;

  const AccountCategoryData({
    required this.accountNumber,
    required this.categoryCodeRange,
    required this.categoryTitle,
    required this.categoryTotal,
    required this.normal,
    required this.subcategories,
  });
}

class AccountSubcategoryData {
  final String subCategoryCode;
  final String subCategoryTitle;
  final String normal;
  final double subTotal;
  final List<Map<String, dynamic>> accounts;

  const AccountSubcategoryData({
    required this.subCategoryCode,
    required this.subCategoryTitle,
    required this.normal,
    required this.subTotal,
    required this.accounts,
  });
}


class AccountModel {
  final String code;
  final String name;
  final String description;
  final String subcategory;
  final String normal;
  final double balance;
  final String status;
  final String statusType;

  const AccountModel({
    required this.code,
    required this.name,
    required this.description,
    required this.subcategory,
    required this.normal,
    required this.balance,
    required this.status,
    required this.statusType,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      subcategory: json['subcategory'] as String,
      normal: json['normal'] as String,
      balance: _parseBalance(json['balance']),
      status: json['status'] as String? ?? '',
      statusType: json['statusType'] as String? ?? 'none',
    );
  }

  static double _parseBalance(dynamic value) {
    if (value is num) return value.toDouble();

    if (value is String) {
      return double.parse(value.replaceAll(',', '').trim());
    }

    throw FormatException('Invalid account balance: $value');
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'description': description,
      'subcategory': subcategory,
      'normal': normal,
      'balance': balance,
      'status': status,
      'statusType': statusType,
    };
  }

  AccountModel copyWith({
    String? code,
    String? name,
    String? description,
    String? subcategory,
    String? normal,
    double? balance,
    String? status,
    String? statusType,
  }) {
    return AccountModel(
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      subcategory: subcategory ?? this.subcategory,
      normal: normal ?? this.normal,
      balance: balance ?? this.balance,
      status: status ?? this.status,
      statusType: statusType ?? this.statusType,
    );
  }
}

// class AccountTypeModel {
//   final String id;
//   final String name;
//   final String normalBalance;

//   const AccountTypeModel({
//     required this.id,
//     required this.name,
//     required this.normalBalance,
//   });
// }

// class AccountSubtypeModel {
//   final String id;
//   final String accountTypeId;
//   final String name;

//   const AccountSubtypeModel({
//     required this.id,
//     required this.accountTypeId,
//     required this.name,
//   });
// }

// class AccountSubcategoryModel {
//   final String id;
//   final String accountSubtypeId;
//   final String name;

//   const AccountSubcategoryModel({
//     required this.id,
//     required this.accountSubtypeId,
//     required this.name,
//   });
// }

// class AccountModel {
//   final String id;
//   final String code;
//   final String name;
//   final String? description;
//   final String subcategoryId;
//   final bool isActive;

//   const AccountModel({
//     required this.id,
//     required this.code,
//     required this.name,
//     this.description,
//     required this.subcategoryId,
//     this.isActive = true,
//   });
// }

// class FiscalPeriodModel {
//   final String id;
//   final String name;
//   final DateTime startDate;
//   final DateTime endDate;

//   const FiscalPeriodModel({
//     required this.id,
//     required this.name,
//     required this.startDate,
//     required this.endDate,
//   });
// }

// class AccountOpeningBalanceModel {
//   final String id;
//   final String accountId;
//   final String fiscalPeriodId;

//   // Keep the database decimal as a string at the API boundary
//   // if you need exact decimal precision.
//   final String amount;
//   final String currency;

//   const AccountOpeningBalanceModel({
//     required this.id,
//     required this.accountId,
//     required this.fiscalPeriodId,
//     required this.amount,
//     this.currency = 'KES',
//   });
// }

// class AccountIntegrationModel {
//   final String id;
//   final String accountId;
//   final String provider;
//   final String status;
//   final String? externalReference;
//   final DateTime? lastSyncedAt;

//   const AccountIntegrationModel({
//     required this.id,
//     required this.accountId,
//     required this.provider,
//     required this.status,
//     this.externalReference,
//     this.lastSyncedAt,
//   });
// }
