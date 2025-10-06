import 'dart:convert';
import 'dart:math';
import 'package:flutter_chat_core/flutter_chat_core.dart' as types;
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';

import '../../share/service/http_service.dart';
import '../../share/urls.dart';

class ChatService {
  static Future<String?> getToken() async {
    final box = await Hive.openBox('authBox');
    return box.get('idToken') as String?;
  }

  static Future<List<types.Message>> sendMessage(String text) async {
    HttpService httpService = HttpService();
    final token = await getToken();
    if (token == null) {
      return [
        types.TextMessage(
          id: '${Random().nextInt(100000)}',
          text: 'Token not found.',
          authorId: 'user2',
        ),
      ];
    }

    try {
      /*final response = await http.post(
        url,
        headers: {
          'token': token,
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"question": text}),
      );*/
      final tempResponse = await httpService.postRequest(uri: AppUrls.chatAsk, json: {"question": text});
      var response = jsonDecode(tempResponse);


      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final botText = data['response']['text'] as String;

        print('+++++++++++++++++++++++++++++++++++++++++++++++++++++');
        print('response: ${response.body}');
        print('+++++++++++++++++++++++++++++++++++++++++++++++++++++');

        List<types.Message> messages = [
          types.TextMessage(
            id: '${Random().nextInt(100000)}',

            text: botText,
            authorId: 'user2',
          ),
        ];

        final tables = data['response']['tables'] as List?;
        if (tables != null && tables.isNotEmpty) {
          for (final table in tables) {
            messages.add(
              types.CustomMessage(
                id: '${Random().nextInt(100000)}',
                authorId: 'user2',
                metadata: {
                  'type': 'table',
                  'title': table['title'],
                  'headers': table['headers'],
                  'rows': table['rows'],
                },
              ),
            );
          }
        }

        final charts = data['response']['charts'] as List?;
        if (charts != null && charts.isNotEmpty) {
          for (final chart in charts) {
            messages.add(
              types.CustomMessage(
                id: '${Random().nextInt(100000)}',
                authorId: 'user2',
                metadata: {
                  'type': 'chart',
                  'chartType': chart['type'],
                  'labels': chart['data']['labels'],
                  'values': chart['data']['values'],
                },
              ),
            );
          }
        }

        return messages;
      } else {
        print('Error: ${response.statusCode}');
        print('Error: ${response.body}');
        return [
          types.TextMessage(
            id: '${Random().nextInt(100000)}',
            authorId: 'user2',
            text: 'Error: ${response.statusCode}',
          ),
        ];
      }
    } catch (e) {
      return [
        types.TextMessage(
          id: '${Random().nextInt(100000)}',
          authorId: 'user2',
          text: 'Failed to communicate with API.',
        ),
      ];
    }
  }

 /* static Future<List<types.Message>> ddgdgdg(String text) async {
    final token = await getToken();
    if (token == null) {
      return [
        types.TextMessage(
          id: '${Random().nextInt(100000)}',
          text: 'Token not found.',
          authorId: 'user2',
        ),
      ];
    }
    await Future.delayed(Duration(seconds: 4));

    // 🧪 MOCKED TEMPORARY RESPONSE FOR TESTING
    final Map<String, dynamic> data = {
      "response": {
        "text":
        "Here's a comparison of your Profit & Loss for January 2025 in tabular form:\n\nYou had a net loss of **\$533.16** in January...",
        "tables": [
          {
            "title": "**January 2025 Profit & Loss**",
            "headers": ["**Category**", "**Amount**"],
            "rows": [
              ["Total Income", "\$1288.50"],
              ["Total Expenses", "\$1821.66"],
              ["Net Income", "-\$533.16"]
            ]
          }
        ],
        "charts": [
          {
            "type": "line",
            "data": {
              "labels": ["jan", "feb", "mar", "apr"],
              "values": [1000.0, 1050.0, 1300.0, 1250.0]
            }
          }
        ]
      }
    };

    final botText = data['response']['text'] as String;

    List<types.Message> messages = [
      types.TextMessage(
        id: '${Random().nextInt(100000)}',
        text: botText,
        authorId: 'user2',
      ),
    ];

    final tables = data['response']['tables'] as List?;
    if (tables != null && tables.isNotEmpty) {
      for (final table in tables) {
        messages.add(
          types.CustomMessage(
            id: '${Random().nextInt(100000)}',
            authorId: 'user2',
            metadata: {
              'type': 'table',
              'title': table['title'],
              'headers': table['headers'],
              'rows': table['rows'],
            },
          ),
        );
      }
    }

    final charts = data['response']['charts'] as List?;
    if (charts != null && charts.isNotEmpty) {
      for (final chart in charts) {
        messages.add(
          types.CustomMessage(
            id: '${Random().nextInt(100000)}',
            authorId: 'user2',
            metadata: {
              'type': 'chart',
              'chartType': chart['type'],
              'labels': chart['data']['labels'],
              'values': chart['data']['values'],
            },
          ),
        );
      }
    }

    return messages;
  }*/


  static String _formatTable(Map table) {
    final title = table['title'] as String;
    final headers = table['headers'] as List;
    final rows = table['rows'] as List;

    final buffer = StringBuffer();
    buffer.writeln(title);
    buffer.writeln(headers.join(" | "));
    buffer.writeln('-' * 30);

    for (final row in rows) {
      buffer.writeln(row.join(" | "));
    }

    return buffer.toString();
  }
}
