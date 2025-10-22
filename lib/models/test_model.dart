import 'package:flutter/material.dart';


class test_model with ChangeNotifier {
  
  double _counter = 0;

  double get counter => _counter;


  void incrementCounter() {

    _counter++;

    notifyListeners();

  }
}