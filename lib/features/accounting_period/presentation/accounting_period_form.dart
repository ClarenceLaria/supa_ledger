import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:supa_ledger/core/database/tables/accounting_period.dart';
import 'package:supa_ledger/features/accounting_period/domain/acc_period_repository.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

class AccountingPeriodViewModel extends ChangeNotifier{
  AccountingPeriodViewModel(this._repository);

  final AccPeriodRepository _repository;

  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _prefixController = TextEditingController();

  TextEditingController get yearController => _yearController;
  TextEditingController get prefixController => _prefixController;

  StreamSubscription<List<AccountingPeriodTable>>? _periodSubscription;
  List<AccountingPeriodTable>? _accountingPeriods;
  AccountingPeriodTable? _customDatePeriod;
  bool _isLoading = false;
  String? _errorMessage;

  List<AccountingPeriodTable>? get accountingPeriod => _accountingPeriods;
  AccountingPeriodTable? get customDatePeriod => _customDatePeriod;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Accounting Period Form Variables
  final int _selectedYear = DateTime.now().year;
  int get selectedYear => _selectedYear;

  dateProvider () {
    _fyCode = 'FY$_selectedYear';
  }

  late  DateTime _fiscalStart = DateTime(_selectedYear, 1, 1);
  late DateTime _customStart = DateTime(_selectedYear, 1, 1);
  late DateTime _customEnd = DateTime(_selectedYear, 1, 31);

  DateTime get fiscalStart => _fiscalStart;
  DateTime get customStart => _customStart;
  DateTime get customEnd => _customEnd;

  String? _buttonText;
  String? _title;
  late String _fyCode;
  late String _codePrefix;
  PeriodFrequency _frequency = PeriodFrequency.monthly;
  bool _autoOpenFirst = true;

  String? get buttonText => _buttonText;
  String? get title => _title;
  String? get fyCode => _fyCode;
  String? get codePrefix => _codePrefix;
  PeriodFrequency get frequency => _frequency;
  bool get autoOpenFirst => _autoOpenFirst;

  void start () {
    if(_periodSubscription != null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _periodSubscription = _repository.watchAccPeriods().listen(
      (period) {
        _accountingPeriods = period;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _errorMessage = 'Could not load Accounting Periods: $error';
      },
    );
    dateProvider();
    _buttonText = generateButtonText(_frequency);
    _codePrefix = generateDefaultPrefix(_frequency);
    _prefixController.text = _codePrefix;
    _yearController.text = _fyCode;
    generatePeriods();
  }

  String generateDefaultPrefix(PeriodFrequency frequency) {
    return switch (frequency) {
      PeriodFrequency.monthly => '$_fyCode-M',
      PeriodFrequency.quarterly => '$_fyCode-Q',
      PeriodFrequency.halfYear => '$_fyCode-H',
      PeriodFrequency.retail445 => '$_fyCode-P',
      PeriodFrequency.customDateSpan => '$_fyCode-Custom',
    };
  }

  String generateButtonText(PeriodFrequency frequency) {
    return switch (frequency) {
      PeriodFrequency.monthly => 'Generate 12 Periods ($_fyCode)',
      PeriodFrequency.quarterly => 'Generate 4 Periods ($_fyCode)',
      PeriodFrequency.halfYear => 'Generate 2 Periods ($_fyCode)',
      PeriodFrequency.retail445 => 'Generate 12 Periods ($_fyCode)',
      PeriodFrequency.customDateSpan => 'Generate 1 Period ($_fyCode)',
    };
  }

  void generatePeriods() {
    final periods = <AccountingPeriodTable>[];
    final createdAt = DateTime.now();

    if (_frequency == PeriodFrequency.customDateSpan) {
      periods.add(AccountingPeriodTable(
          id: 0,
          title: 'Custom Period',
          periodCode: '${_codePrefix}01',
          startDate: customStart,
          endDate: customEnd,
          createdAt: createdAt,
          status: _autoOpenFirst
            ? AccountingPeriodStatus.open
            : AccountingPeriodStatus.planned,
          isOpeningPeriod: false,
        )
      );
        _accountingPeriods = periods;
        notifyListeners();
        return;
    }

    final count = switch (_frequency) {
      PeriodFrequency.monthly => 12,
      PeriodFrequency.quarterly => 4,
      PeriodFrequency.halfYear => 2,
      PeriodFrequency.retail445 => 12,
      PeriodFrequency.customDateSpan => 1,
    };

    for (int i = 0; i < count; i++) {
      late DateTime start;
      late DateTime end;
      final periodNumber = (i + 1).toString().padLeft(2, "0");

      switch (_frequency) {
        case PeriodFrequency.monthly:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + i,
          );
          end = DateTime(start.year, start.month + 1, 0);
          break;

        case PeriodFrequency.quarterly:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + (i * 3),
          );
          end = DateTime(start.year, start.month + 3, 0);
          break;

        case PeriodFrequency.halfYear:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + (i * 6),
          );
          end = DateTime(start.year, start.month + 6, 0);
          break;

        case PeriodFrequency.retail445:
          const weeks = [4, 4, 5];

          start = i == 0
              ? fiscalStart
              : periods.last.endDate.add(
                  const Duration(days: 1),
                );

          end = start.add(
            Duration(days: weeks[i % 3] * 7 - 1),
          );
          break;

        case PeriodFrequency.customDateSpan:
          continue;
      }

      final title = generateReportTitle(frequency: _frequency, startDate: start, endDate: end);

      periods.add(
        AccountingPeriodTable(
          id: 0,
          title: title,
          periodCode: '$_codePrefix$periodNumber',
          startDate: start,
          endDate: end,
          createdAt: createdAt,
          status: _autoOpenFirst && i == 0
        ? AccountingPeriodStatus.open
        : AccountingPeriodStatus.planned,
          isOpeningPeriod: false,
        ),
      );
    }

    _accountingPeriods = periods;
    notifyListeners();
  }

String generateReportTitle({
    required PeriodFrequency frequency,
    required DateTime startDate,
    required DateTime endDate,
  }) {
  final formattedEndDate =
      '${monthName(endDate.month)} ${endDate.day}, ${endDate.year}';

  switch (frequency) {
    case PeriodFrequency.monthly:
    case PeriodFrequency.retail445:
      return 'For the Month Ended $formattedEndDate';

    case PeriodFrequency.quarterly:
    case PeriodFrequency.halfYear:
      return 'For the ${frequency == PeriodFrequency.quarterly ? 'Three' : 'Six'} '
          'Months Ended $formattedEndDate';

    case PeriodFrequency.customDateSpan:
      return 'For the Period Ended $formattedEndDate';
  }
}

String monthName(int month) {
  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  return months[month - 1];
}

  void setFrequency (PeriodFrequency freq) {
    _frequency = freq;
    _codePrefix = generateDefaultPrefix(_frequency);
    _buttonText = generateButtonText(_frequency);
    generatePeriods();
    notifyListeners();
  }

  void setCustomStart(DateTime date) {
    _customStart = date;
    notifyListeners();
  }

  void setCustomEnd(DateTime date) {
    _customEnd = date;
    notifyListeners();
  }

  void setFiscalStart(DateTime date) {
    _fiscalStart = date;
    notifyListeners();
  }

  void setAutoOpen(bool value){
    _autoOpenFirst = value;
    notifyListeners();
  }

  void setCodePrefix(String prefix){
    _codePrefix = prefix;
    generatePeriods();
    notifyListeners();
  }

  void setFyCode(String code){
    _fyCode = code;
    notifyListeners();
  }
}