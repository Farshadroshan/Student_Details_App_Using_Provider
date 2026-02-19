import 'package:flutter/material.dart';

class UiProvider extends ChangeNotifier{
  bool isGrid = true;
  bool isSearching = false;


  void toggleView(){
    isGrid = !isGrid;
    notifyListeners();
  }

  void toggleSearch(){
    isSearching = !isSearching;
    notifyListeners();
  }

  void closeSearch(){
    isSearching = false;
    notifyListeners();
  }
}