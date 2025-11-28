import 'package:flutter/foundation.dart';

class SettingsProvider extends ChangeNotifier {
  bool _autoConnect = false;
  bool _startOnBoot = false;
  bool _minimizeToTray = true;
  bool _darkMode = false;
  String _language = 'zh_CN';
  int _logLevel = 1; // 0: Debug, 1: Info, 2: Warn, 3: Error

  bool get autoConnect => _autoConnect;
  bool get startOnBoot => _startOnBoot;
  bool get minimizeToTray => _minimizeToTray;
  bool get darkMode => _darkMode;
  String get language => _language;
  int get logLevel => _logLevel;

  void setAutoConnect(bool value) {
    _autoConnect = value;
    notifyListeners();
  }

  void setStartOnBoot(bool value) {
    _startOnBoot = value;
    notifyListeners();
  }

  void setMinimizeToTray(bool value) {
    _minimizeToTray = value;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _darkMode = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    _language = value;
    notifyListeners();
  }

  void setLogLevel(int value) {
    _logLevel = value;
    notifyListeners();
  }
}
