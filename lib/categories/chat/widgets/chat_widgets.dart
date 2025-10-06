import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart' as types;

Padding buildReaction() {
  return Padding(
    padding: const EdgeInsets.only(top: 15),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(height: 24,child: Image.asset("assets/images/icons/copy.png", )),
        const SizedBox(width: 10),
        Icon(CupertinoIcons.hand_thumbsup, color: Color(0xffE5E9F2), size: 20.0),
        const SizedBox(width: 10),
        Icon(CupertinoIcons.hand_thumbsdown, color: Color(0xffE5E9F2), size: 20.0),
      ],
    ),
  );
}

Widget buildTableOrChart(var message) {
  return Container(
    //padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    margin: const EdgeInsets.symmetric(vertical: 4),

    child: Text(
      message.text.replaceAll(RegExp(r'\*\*'), ''),
      style: const TextStyle(color: Colors.white, fontSize: 14, fontFamily: "Inter", height: 2 ),
    ),
  );
}

Container buildSenderText(types.TextMessage message) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    margin: const EdgeInsets.symmetric(vertical: 4),
    decoration: BoxDecoration(
      color: Color(0xff1C1C1E),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
        bottomLeft: Radius.circular(10),
      ),
    ),
    child: Text(
      message.text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontFamily: "Inter",
      ),
    ),
  );
}