import 'package:flutter/material.dart';

import '../../data/models/hair_profile_model.dart';

// === Quiz ViewModel ===
class QuizViewModel extends ChangeNotifier {
  // === Properties ===
  static const int totalPages = 7;

  final PageController pageController = PageController();
  int _currentPage = 0;

  HairType? _hairType;
  Oiliness? _oiliness;
  DamageLevel? _damageLevel;
  ChemicalLevel? _chemicalLevel;
  HairGoal? _goal;
  int _washFrequency = 3;
  HeatUsage? _heatUsage;

  // === Getters ===
  int get currentPage => _currentPage;
  double get progress => (_currentPage + 1) / totalPages;
  bool get isLastPage => _currentPage == totalPages - 1;

  HairType? get hairType => _hairType;
  Oiliness? get oiliness => _oiliness;
  DamageLevel? get damageLevel => _damageLevel;
  ChemicalLevel? get chemicalLevel => _chemicalLevel;
  HairGoal? get goal => _goal;
  int get washFrequency => _washFrequency;
  HeatUsage? get heatUsage => _heatUsage;

  bool get canProceed {
    switch (_currentPage) {
      case 0:
        return _hairType != null;
      case 1:
        return _oiliness != null;
      case 2:
        return _damageLevel != null;
      case 3:
        return _chemicalLevel != null;
      case 4:
        return _goal != null;
      case 5:
        return true; // washFrequency always has a default
      case 6:
        return _heatUsage != null;
      default:
        return false;
    }
  }

  bool get canBuildProfile =>
      _hairType != null &&
      _oiliness != null &&
      _damageLevel != null &&
      _chemicalLevel != null &&
      _goal != null &&
      _heatUsage != null;

  // === Setters ===
  void setHairType(HairType value) {
    _hairType = value;
    notifyListeners();
    _autoAdvance();
  }

  void setOiliness(Oiliness value) {
    _oiliness = value;
    notifyListeners();
    _autoAdvance();
  }

  void setDamageLevel(DamageLevel value) {
    _damageLevel = value;
    notifyListeners();
    _autoAdvance();
  }

  void setChemicalLevel(ChemicalLevel value) {
    _chemicalLevel = value;
    notifyListeners();
    _autoAdvance();
  }

  void setGoal(HairGoal value) {
    _goal = value;
    notifyListeners();
    _autoAdvance();
  }

  void setWashFrequency(int value) {
    _washFrequency = value;
    notifyListeners();
  }

  void setHeatUsage(HeatUsage value) {
    _heatUsage = value;
    notifyListeners();
  }

  // === Navigation ===
  void nextPage() {
    if (_currentPage < totalPages - 1) {
      _currentPage++;
      pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
      notifyListeners();
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
      notifyListeners();
    }
  }

  void onPageChanged(int page) {
    _currentPage = page;
    notifyListeners();
  }

  // === Build Profile ===
  HairProfileModel buildProfile() {
    return HairProfileModel(
      hairType: _hairType!,
      oiliness: _oiliness!,
      damageLevel: _damageLevel!,
      chemicalLevel: _chemicalLevel!,
      goal: _goal!,
      washFrequency: _washFrequency,
      heatUsage: _heatUsage!,
    );
  }

  // === Private ===
  void _autoAdvance() {
    Future.delayed(const Duration(milliseconds: 350), () {
      if (!isLastPage) {
        nextPage();
      }
    });
  }

  // === Lifecycle ===
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
