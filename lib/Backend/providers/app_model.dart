import 'package:flutter/foundation.dart';

class AppModel extends ChangeNotifier {
  String _welcome = 'Home Page (placeholder)';

  String get welcome => _welcome;

  void setWelcome(String w) {
    _welcome = w;
    notifyListeners();
  }
}
