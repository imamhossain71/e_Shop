import 'dart:async';
import 'package:flutter/cupertino.dart';

class CartProvider extends ChangeNotifier {
  reloadTotalPrice() {
    notifyListeners();
  }

  delayBuildTotalPrice() {
    Timer(const Duration(seconds: 1), () {
      notifyListeners();
    });
  }
}
