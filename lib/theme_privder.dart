import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool isDarkMode = false;

  void toggleModel() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }
}
