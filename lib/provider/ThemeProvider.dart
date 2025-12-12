import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class Themeprovider extends ChangeNotifier {
  bool _isDark = false;
  final _box = Hive.box('setting');

  Themeprovider() {
    _isDark = _box.get('darkMode', defaultValue: false);
  }

  bool get isDark => _isDark;

  void setTheme() {
    _isDark = !_isDark;
    _box.put('darkMode', _isDark); // persist
    notifyListeners();
  }
}
