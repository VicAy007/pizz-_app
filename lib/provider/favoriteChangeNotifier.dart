import 'package:flutter/widgets.dart';

class Favoritechangenotifier with ChangeNotifier {
  bool _isFavorited;
  final int _favoriteCount;

  Favoritechangenotifier(this._favoriteCount, this._isFavorited);

  bool get isFavorited => _isFavorited;

  int get favoriteCount => _favoriteCount + (_isFavorited ? 1 : 0);

  set isFavorited(bool isFavorited) {
    _isFavorited = isFavorited;
    notifyListeners();
  }
}
