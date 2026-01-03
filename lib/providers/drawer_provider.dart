import 'package:flutter/material.dart';

class DrawerProvider extends ChangeNotifier {
  bool _isDrawerVisible = false;

  bool get isDrawerVisible => _isDrawerVisible;

  set isDrawerVisible(bool value) {
    _isDrawerVisible = value;
    notifyListeners();
  }
}