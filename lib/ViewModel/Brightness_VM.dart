import 'package:flutter/foundation.dart';

class BrightnessProvider with ChangeNotifier {

  double _value = 1.0;
  double get value => _value;

  void setBrightness (double val) {

    _value = val;
    notifyListeners();

  }
}