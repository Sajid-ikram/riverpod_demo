import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FilePickerProvider extends ChangeNotifier{

  bool isFIleSelected = false;
  String fileName = "Unknown File Name";
  String fileType = "Unknown Type";

  void changeFileSelectionState({required bool value, String? name, String? type}) {
    isFIleSelected = value;
    if (name != null) {
      fileName = name;
    }
    if (type != null) {
      fileType = type;
    }
    notifyListeners();
  }

  void resetFileSelection() {
    isFIleSelected = false;
    fileName = "Unknown File Name";
    fileType = "Unknown Type";
    notifyListeners();
  }

}