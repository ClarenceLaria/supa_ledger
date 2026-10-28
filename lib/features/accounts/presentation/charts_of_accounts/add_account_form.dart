
import 'package:flutter/foundation.dart';

class AddAccountFormProvider extends ChangeNotifier {
  int _currentStep = 0;
  int _maxReachedStep = 0;

  int get currentStep => _currentStep;
  int get maxReachedStep => _maxReachedStep;

  int accountTypeId = 0;
  int accountSubtypeId = 0;
  int accountCode = 0;
  String accountName = '';
  String description = '';
  int openingBalanceCents = 0;
  bool isActive = true;
  String syncStatus = 'local';

  final Map<int, bool> _completedSteps = {};
  Map<int, bool> get completedSteps =>
      Map.unmodifiable(_completedSteps);

  // Step 0: Account type
  bool validateStep0() => accountTypeId > 0;

  // Step 1: Account subtype
  bool validateStep1() => accountSubtypeId > 0;

  // Step 2: Account specifications
  bool validateStep2() => accountName.trim().isNotEmpty;

  void setAccountType(int id) {
    if (accountTypeId == id) return;

    accountTypeId = id;
    accountSubtypeId = 0;

    // A change to an earlier selection invalidates later steps.
    _completedSteps.remove(1);
    _completedSteps.remove(2);

    if (_currentStep > 0) _currentStep = 0;
    _maxReachedStep = 0;

    notifyListeners();
  }

  void setAccountSubtype(int id) {
    accountSubtypeId = id;
    _completedSteps.remove(1);
    _completedSteps.remove(2);
    notifyListeners();
  }

  void setAccountName(String value) {
    accountName = value;
    notifyListeners();
  }

  void setDescription(String value) {
    description = value;
    notifyListeners();
  }

  void setOpeningBalanceCents(int value) {
    openingBalanceCents = value;
    notifyListeners();
  }

  void setIsActive(bool value) {
    isActive = value;
    notifyListeners();
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        return validateStep0();
      case 1:
        return validateStep1();
      case 2:
        return validateStep2();
      default:
        return false;
    }
  }

  bool nextStep() {
    if (!_validateCurrentStep()) return false;

    _completedSteps[_currentStep] = true;

    if (_currentStep < 2) {
      _currentStep++;
      if (_currentStep > _maxReachedStep) {
        _maxReachedStep = _currentStep;
      }
    }

    notifyListeners();
    return true;
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= _maxReachedStep) {
      _currentStep = step;
      notifyListeners();
    }
  }

  void resetForm() {
    _currentStep = 0;
    _maxReachedStep = 0;
    accountTypeId = 0;
    accountSubtypeId = 0;
    accountName = '';
    description = '';
    openingBalanceCents = 0;
    isActive = true;
    syncStatus = 'local';
    _completedSteps.clear();
    notifyListeners();
  }
}
