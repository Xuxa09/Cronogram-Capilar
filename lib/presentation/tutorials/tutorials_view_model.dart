import 'package:flutter/foundation.dart';
import '../../data/models/tutorial_model.dart';
import '../../data/services/tutorial_data_service.dart';

// === Tutorials ViewModel ===
class TutorialsViewModel extends ChangeNotifier {
  final TutorialDataService _service;

  TutorialsViewModel(this._service);

  // === Properties ===
  List<TutorialModel> _tutorials = [];
  List<TutorialModel> get tutorials => _tutorials;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _hasLoadedOnce = false;
  bool get hasLoadedOnce => _hasLoadedOnce;

  // === Methods ===
  Future<void> loadTutorials(String localeCode) async {
    if (!_hasLoadedOnce) {
      _isLoading = true;
      notifyListeners();
    }

    // Simulate network delay on first load for shimmer
    if (!_hasLoadedOnce) {
      await Future.delayed(const Duration(milliseconds: 400));
    }

    _tutorials = _service.getAllTutorials(localeCode);
    _isLoading = false;
    _hasLoadedOnce = true;
    notifyListeners();
  }

  // === Reload (on locale change) ===
  void reload(String localeCode) {
    _tutorials = _service.getAllTutorials(localeCode);
    notifyListeners();
  }
}
