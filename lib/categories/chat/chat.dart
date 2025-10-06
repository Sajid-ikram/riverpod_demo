import 'dart:math';
import 'package:finz/categories/chat/provider/message_provider.dart';
import 'package:finz/categories/chat/widgets/ai_text_field.dart';
import 'package:finz/categories/chat/widgets/build_bar_chart.dart';
import 'package:finz/categories/chat/widgets/build_line_chart.dart';
import 'package:finz/categories/chat/widgets/build_pie_chart.dart';
import 'package:finz/categories/chat/widgets/build_table.dart';
import 'package:finz/categories/chat/widgets/chat_widgets.dart';
import 'package:finz/categories/chat/widgets/custom_app_bar.dart';
import 'package:finz/categories/chat/widgets/privacy_terms.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart' as types;

import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import '../../Share/colors.dart';
import 'ai_cfo.dart';
import 'chat_service.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';

class MyChat extends StatefulWidget {
  const MyChat({super.key});

  @override
  MyChatState createState() => MyChatState();
}

class MyChatState extends State<MyChat> {
  final _chatController = types.InMemoryChatController();
  final TextEditingController _textController = TextEditingController();
  int loadingNumber = 0;

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  void _handleSendPressed() async {
    var pro = Provider.of<MessageProvider>(context, listen: false);
    pro.changeMessageState(2);

    loadingNumber++;
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    final userMessage = types.TextMessage(
      id: '${Random().nextInt(100000)}',
      authorId: 'user1',
      text: text,
    );

    _chatController.insertMessage(userMessage);
    _textController.clear();

    //--------------------------------------
    final loadingMessage = types.TextMessage(
      id: '$loadingNumber',
      authorId: 'user2',
      text: "Loading",
    );

    _chatController.insertMessage(loadingMessage);
    //--------------------------------------

    List<types.Message> responses = await ChatService.sendMessage(text);
    for (final responseMessage in responses) {
      _chatController.removeMessage(loadingMessage);
      _chatController.insertMessage(responseMessage);
    }
    // adding reaction
    final reactionMessage = types.TextMessage(
      id: '$loadingNumber',
      authorId: 'user2',
      text: "Reaction",
    );

    _chatController.insertMessage(reactionMessage);
    pro.changeMessageState(0);
  }

  var theme = types.ChatTheme(
    colors: types.ChatColors(
      primary: Color(0xff1C1C1E),
      onPrimary: Colors.white,
      surface: AppColors.scaffoldBackground,
      onSurface: Colors.white,
      surfaceContainer: AppColors.scaffoldBackground,
      surfaceContainerLow: Color(0xff1C1C1E).withOpacity(0.5),
      surfaceContainerHigh: Color(0xff1C1C1E).withOpacity(0.5),
    ),
    typography: types.ChatTypography.standard(fontFamily: 'Inter'),
    shape: BorderRadius.circular(12),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AiAppBar(context),
      body: Column(
        children: [
          SizedBox(height: 30),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Chat(
                chatController: _chatController,
                currentUserId: 'user1',
                onMessageSend: (_) {},
                // disable default input bar
                theme: theme,
                builders: types.Builders(
                  composerBuilder: (context) => SizedBox(),
                  emptyChatListBuilder:
                      (context) => AI_CPO(
                        handleSendPressed: _handleSendPressed,
                        textController: _textController,
                      ),
                  textMessageBuilder: (context, message, index) {
                    // Example customization
                    final isFromUser = message.authorId == 'user1';

                    return Align(
                      alignment:
                          isFromUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                      child:
                          isFromUser
                              ? buildSenderText(message)
                              : buildReceiverText(message),
                    );
                  },
                  customMessageBuilder: (context, message, index) {
                    final meta = message.metadata ?? {};
                    final type = meta['type'];
                    print(meta['chartType']);
                    print(
                      "++++++++++++++++++++++++++++++++++++++++++++++++ ------------ 1",
                    );

                    if (type == 'table') {
                      return buildTableWidget(meta);
                    } else if (type == 'chart') {
                      if (meta['chartType'] == 'bar') {
                        return buildBarChartWidget(meta);
                      } else if (meta['chartType'] == 'pie') {
                        return buildPieChartWidget(meta, context);
                      } else if (meta['chartType'] == 'line') {
                        return buildLineChartWidget(meta, context);
                      } else {
                        print("Unknown chart type: ${meta['chartType']}");
                        print(
                          "++++++++++++++++++++++++++++++++++++++++++++++++",
                        );
                      }
                      //return buildBarChartWidget(meta);
                    }
                    return SizedBox();
                  },
                ),
                resolveUser: (types.UserID id) async {
                  return types.User(
                    id: id,
                    name: id == 'user1' ? 'You' : 'AI Bot',
                  );
                },
              ),
            ),
          ),

          // ⬇️ Custom text editor
          buildAiTextField(context, _textController, _handleSendPressed),
          const SizedBox(height: 20),
          privacyTerms(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget buildReceiverText(types.TextMessage message) {
    return message.text == "Loading"
        ? Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SpinKitThreeBounce(
              color: Colors.white,
              size: 20.0,
              duration: const Duration(milliseconds: 1200),
            ),
          ],
        )
        : message.text == "Reaction"
        ? buildReaction()
        : buildTableOrChart(message);
  }
}
