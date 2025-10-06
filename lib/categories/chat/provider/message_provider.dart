import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessageProvider extends ChangeNotifier{

  static List<String> fileList = ["idle", 'writing', 'waiting'];


  String messageState = fileList[0];

  void changeMessageState(int index)  {
    if (index >= 0 && index < fileList.length) {
      messageState = fileList[index];
      notifyListeners();
    } else {
      throw Exception("Index out of range for fileList");
    }

  }


}