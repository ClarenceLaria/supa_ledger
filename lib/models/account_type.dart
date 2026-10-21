
class AccountTypeData {
  final int accountNumber;
  final String categoryCodeRange;
  final String categoryTitle;
  final double categoryTotal;
  final String normal;
  final List<AccountSubTypeData> subcategories;

  const AccountTypeData({
    required this.accountNumber,
    required this.categoryCodeRange,
    required this.categoryTitle,
    required this.categoryTotal,
    required this.normal,
    required this.subcategories,
  });
}

class AccountSubTypeData {
  final String subCategoryCode;
  final String subCategoryTitle;
  final String normal;
  final double subTotal;
  final List<AccountModel> accounts;

  const AccountSubTypeData({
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

// class AccountClassData {
//   final int accountNumber;
//   final String codeRange;
//   final String title;
//   final double total;
//   final String normal;
//   final List<AccountTypeData> types;

//   const AccountClassData({
//     required this.accountNumber,
//     required this.codeRange,
//     required this.title,
//     required this.total,
//     required this.normal,
//     required this.types,
//   });
// }

// class AccountTypeData {
//   final String code;
//   final String title;
//   final String normal;
//   final double total;
//   final List<AccountSubtypeData> subtypes;

//   const AccountTypeData({
//     required this.code,
//     required this.title,
//     required this.normal,
//     required this.total,
//     required this.subtypes,
//   });
// }

// class AccountSubtypeData {
//   final String code;
//   final String title;
//   final String normal;
//   final double total;
//   final List<AccountLedgerModel> ledgers;

//   const AccountSubtypeData({
//     required this.code,
//     required this.title,
//     required this.normal,
//     required this.total,
//     required this.ledgers,
//   });
// }

// class AccountLedgerModel {
//   final String code;
//   final String name;
//   final String description;
//   final String subtypeCode;
//   final String normal;
//   final double balance;
//   final String status;
//   final String statusType;

//   const AccountLedgerModel({
//     required this.code,
//     required this.name,
//     required this.description,
//     required this.subtypeCode,
//     required this.normal,
//     required this.balance,
//     required this.status,
//     required this.statusType,
//   });

//   factory AccountLedgerModel.fromJson(Map<String, dynamic> json) {
//     return AccountLedgerModel(
//       code: json['code'] as String,
//       name: json['name'] as String,
//       description: json['description'] as String? ?? '',
//       subtypeCode: json['subtypeCode'] as String,
//       normal: json['normal'] as String,
//       balance: _parseBalance(json['balance']),
//       status: json['status'] as String? ?? '',
//       statusType: json['statusType'] as String? ?? 'none',
//     );
//   }

//   static double _parseBalance(dynamic value) {
//     if (value is num) return value.toDouble();

//     if (value is String) {
//       final parsed = double.tryParse(value.replaceAll(',', '').trim());

//       if (parsed != null) return parsed;
//     }

//     throw FormatException('Invalid account balance: $value');
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'code': code,
//       'name': name,
//       'description': description,
//       'subtypeCode': subtypeCode,
//       'normal': normal,
//       'balance': balance,
//       'status': status,
//       'statusType': statusType,
//     };
//   }

//   AccountLedgerModel copyWith({
//     String? code,
//     String? name,
//     String? description,
//     String? subtypeCode,
//     String? normal,
//     double? balance,
//     String? status,
//     String? statusType,
//   }) {
//     return AccountLedgerModel(
//       code: code ?? this.code,
//       name: name ?? this.name,
//       description: description ?? this.description,
//       subtypeCode: subtypeCode ?? this.subtypeCode,
//       normal: normal ?? this.normal,
//       balance: balance ?? this.balance,
//       status: status ?? this.status,
//       statusType: statusType ?? this.statusType,
//     );
//   }
// }