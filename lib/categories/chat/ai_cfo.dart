import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;

import '../../Share/app_routes.dart';
import '../../Share/colors.dart';
import '../../share/urls.dart';
import '../account/ui/login_signup/login_signup_screen.dart';

class AI_CPO extends StatefulWidget {
  AI_CPO({
    Key? key,
    required this.textController,
    required this.handleSendPressed,
  }) : super(key: key);

  final TextEditingController textController;
  final void Function() handleSendPressed;

  @override
  State<AI_CPO> createState() => _AI_CPOState();
}

class _AI_CPOState extends State<AI_CPO> {
  List<dynamic> prompts = [];
  bool isLoading = true;
  bool isLoadingFail = false;

  @override
  void initState() {
    // TODO: implement initState
    fetchPrompts();
    //startTokenRefreshTimer();

    super.initState();
  }

  Future<void> fetchPrompts() async {
    final box = await Hive.openBox('authBox');
    final token = box.get('idToken');

    if (token == null) {
      print('Token not found.');
      return;
    }

    final url = Uri.parse(AppUrls.getPrompts);

    final response = await http.get(
      url,
      headers: {
        'token': token.trim(),
        'Authorization': 'Bearer ${token.trim()}',
        'Accept': 'application/json',
      },
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        prompts = data['sample_questions'];
        isLoading = false;
      });
    } else {
      print('Failed to load prompts');
      showBottomSnackbar(context, "Token Expired");
      final box = await Hive.openBox('authBox');
      await box.clear();
      AppRoutes(context).push(LoginSignupScreen());
    }
  }

/*  void startTokenRefreshTimer() {
    Timer.periodic(const Duration(minutes: 30), (timer) async {
      final box = Hive.box('authBox');
      final refreshToken = box.get('refresh_token');

      if (refreshToken == null || refreshToken.toString().isEmpty) {
        print('No refresh token found.');
        return;
      }

      final url = Uri.parse('https://api.finzcard.com/dev/auth/refresh-token');
      final headers = {'Content-Type': 'application/json'};
      final body = jsonEncode({"refresh_token": refreshToken});

      try {
        final response = await http.post(url, headers: headers, body: body);

        if (response.statusCode == 200) {
          print('Token refreshed successfully.');
          // No need to update Hive — token remains the same
        } else {
          print(
            'Refresh request failed: ${response.statusCode} - ${response.body}',
          );
        }
      } catch (e) {
        print('Error during token refresh: $e');
      }
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height:
            MediaQuery.of(context).size.height -
            MediaQuery.of(context).padding.top -
            kToolbarHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 140),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'How can AI CFO help\nyou today?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else
              ...prompts
                  .take(3)
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 8,
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1C1C1E),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          widget.textController.text = item['question'];
                          widget.handleSendPressed();
                        },
                        child: Text(
                          item['question'],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFFC3C3C3),
                          ),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

void showBottomSnackbar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: TextStyle(color: Colors.white)),
      backgroundColor: AppColors.grey26,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ),
  );
}
