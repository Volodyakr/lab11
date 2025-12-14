import 'package:flutter/material.dart';

class ColorProvider with ChangeNotifier {
  int _red = 0;
  int _green = 0;
  int _blue = 0;

  int get red => _red;
  int get green => _green;
  int get blue => _blue;

  Color get color => Color.fromRGBO(_red, _green, _blue, 1);

  void setRed(double value) {
    _red = value.toInt();
    notifyListeners();
  }

  void setGreen(double value) {
    _green = value.toInt();
    notifyListeners();
  }

  void setBlue(double value) {
    _blue = value.toInt();
    notifyListeners();
  }

  String get hex =>
      '#${_red.toRadixString(16).padLeft(2, '0')}${_green.toRadixString(16).padLeft(2, '0')}${_blue.toRadixString(16).padLeft(2, '0')}'.toUpperCase();
}