import 'package:flutter/foundation.dart';

class AddAccountFormProvider with ChangeNotifier {
  int _currentStep = 0;
  int _maxReachedStep = 0;

  int get currentStep => _currentStep;
  int get maxReachedStep => _maxReachedStep;

  // Form Data Fields
  int accountTypeId = 0;
  int accountSubtypeId = 0;
  String accountName = '';
  String description = '';
  int openingBalanceCents = 0;
  bool isActive = true;
  String syncStatus = 'local';

  // Track completed steps explicitly if needed
  final Map<int, bool> _completedSteps = {};
  Map<int, bool> get completedSteps => _completedSteps;

  // Step 0 Validation: Ensure a valid type ID has been selected (e.g., non-zero)
  bool validateStep0() {
    return accountTypeId != 0;
  }

  // Step 1 Validation: Ensure a valid subtype ID has been selected (e.g., non-zero)
  bool validateStep1() {
    return accountSubtypeId != 0;
  }

  // Step 2 Validation: Ensure account name is not empty
  bool validateStep2() {
    return accountName.trim().isNotEmpty && description.isNotEmpty && openingBalanceCents != 0;
  }

  void nextStep() {
    bool isValid = false;
    if (_currentStep == 0) isValid = validateStep0();
    if (_currentStep == 1) isValid = validateStep1();
    if (_currentStep == 2) isValid = validateStep2();

    if (isValid) {
      // Mark current step as completed before moving forward
      _completedSteps[_currentStep] = true;

      if (_currentStep < 2) { 
        _currentStep++;
        if (_currentStep > _maxReachedStep) {
          _maxReachedStep = _currentStep;
        }
        notifyListeners();
      }
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  void goToStep(int step) {
    if (step <= _maxReachedStep) {
      _currentStep = step;
      notifyListeners();
    }
  }

  // Complete Step logic: Updates completion status manually if triggered by UI
  void completeStep(int step) {
    _completedSteps[step] = true;
    notifyListeners();
  }

  // Helper method to reset the entire form state upon submission or cancel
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