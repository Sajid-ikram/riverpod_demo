import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Share/app_routes.dart';
import '../../../Share/colors.dart';
import '../../quick_books_web_view/quick_books_web_view.dart';
import '../provider/file_picker_provider.dart';
import '../provider/message_provider.dart';
import 'attach_file.dart';

Container buildAiTextField(
  BuildContext context,
  TextEditingController _textController,
  void Function() _handleSendPressed,
) {
  var size = MediaQuery.of(context).size;
  var pro = Provider.of<MessageProvider>(context, listen: false);
  return Container(
    width: size.width - 32,
    padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
    decoration: BoxDecoration(
      color: Color(0xff1C1C1E),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Consumer<FilePickerProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (provider.isFIleSelected)
              Container(
                height: size.width * 0.11,
                width: size.width * 0.4,
                color: Colors.transparent,
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: Container(
                        height: size.width * 0.09,
                        width: size.width * 0.39,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.black,
                        ),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Text(
                                  provider.fileName,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                    fontFamily: "Inter",
                                  ),
                                ),
                                Text(
                                  provider.fileType,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontFamily: "Inter",
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: InkWell(
                        onTap: () {
                          provider.resetFileSelection();
                        },
                        child: Icon(
                          Icons.cancel,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            TextField(
              style: TextStyle(color: Colors.white),
              maxLines: provider.isFIleSelected ? 1 : 3,
              controller: _textController,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  pro.changeMessageState(1);
                } else {
                  pro.changeMessageState(0);
                }
              },
              decoration: InputDecoration(
                hintText: 'Type a message',
                hintStyle: TextStyle(
                  color: Color(0xff7E7E7F),
                  fontFamily: "Inter",
                  fontSize: 14,
                ),
                border: InputBorder.none,
                fillColor: Colors.transparent,
              ),
            ),
            Row(
              children: [
                GestureDetector(
                  onTapDown: (TapDownDetails details) {
                    final tapPosition = details.globalPosition;
                    showAttachmentMenu(context: context, position: tapPosition);
                  },
                  child: SizedBox(
                    height: 36,
                    width: 36,
                    child: Image.asset(
                      "assets/images/icons/plus.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 5),
                IconButton(
                  onPressed: () {
                    AppRoutes(context).push(QuickBooksWebView());
                  },
                  icon: SizedBox(
                    height: 36,
                    width: 36,
                    child: Image.asset(
                      "assets/images/icons/qb.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Placeholder for QB icon
                const SizedBox(width: 12),
                Spacer(),
                Consumer<MessageProvider>(
                  builder: (context, messageProvider, child) {
                    return IconButton(
                      onPressed: _handleSendPressed,
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(scale: animation, child: child);
                        },
                        child: Image.asset(
                          messageProvider.messageState == 'idle'
                              ? "assets/images/icons/cantSend.png"
                              : messageProvider.messageState == 'writing'
                              ? "assets/images/icons/send.png"
                              : "assets/images/icons/stop.png",
                          key: ValueKey<String>(messageProvider.messageState),
                          scale: 2,
                        ),
                      ),

                    );
                  },
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
