import 'package:flutter/material.dart';

// === Onboarding ViewModel ===
class OnboardingViewModel extends ChangeNotifier {
  // === Properties ===
  final PageController pageController = PageController();
  static const int totalPages = 3;

  int _currentPage = 0;
  int get currentPage => _currentPage;

  bool get isLastPage => _currentPage == totalPages - 1;

  // === Page Control ===
  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (!isLastPage) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void skipToEnd() {
    pageController.animateToPage(
      totalPages - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  // === Lifecycle ===
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
