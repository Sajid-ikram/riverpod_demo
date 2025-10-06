import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;

import '../../../../Share/app_routes.dart';
import '../../../../Share/colors.dart';
import '../../../../Share/constants.dart';
import '../../../../Share/global.dart';
import '../../../../Share/utils.dart';
import '../../../../Share/widgets/button.dart';
import '../../../../Share/widgets/custom_app_bar.dart';
import '../../../../Share/widgets/custom_scaffold.dart';
import '../../../../Share/widgets/resend_code_button.dart';
import '../../../../share/local_storage.dart';
import '../../../chat/ai_cfo.dart';
import '../../../chat/chat.dart';
import '../providers/pin_base_user_notifier.dart';

class PinBaseUser extends ConsumerStatefulWidget {
  const PinBaseUser({Key? key, required this.args}) : super(key: key);
  final PinBaseUserArguments args;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPinEntryState();
}

class _LoginPinEntryState extends ConsumerState<PinBaseUser> {
  @override
  void initState() {
    _getTitleText();
    super.initState();
  }

  final TextEditingController _pinController = TextEditingController();


  String text = '';

/*  Future<void> loginAndStoreToken() async {
    final url = Uri.parse('https://api.finzcard.com/dev/auth/login');

    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({
      "email": "dhanyaaleena@gmail.com",
      "password": "123456",
    });
    print("++++++++++++++++++++++++++++++++++++ ----------");

    try {
      final response = await http.post(url, headers: headers, body: body);
      print('Response status --------- : ${response.statusCode}');
      print("++++++++++++++++++++++++++++++++++++ ---------- 111");
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final idToken = data['id_token'];
        print('ID Token: $idToken');
        print(data);

        final box = Hive.box('authBox');
        await box.put('idToken', idToken);

        log('Token stored in Hive: $idToken');
        AppRoutes(context).pushReplacement(MyChat());
      } else {
        print('Login failed: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Error during login: $e');
    }
    print("++++++++++++++++++++++++++++++++++++ ---------- end");
  }*/

  @override
  Widget build(BuildContext context) {
    print("++++++++++++++++++++++++++++++++++++++   df");
    ref.listen(pinBaseUserNotifier, (previous, next) {
      if (next is AsyncData) {
        _handleNavigation();
      }

      AppUtils.handleError(next, context);
    });

    /*  ref.listen(resetPinNotifier, (previous, next) {
      if (next is AsyncData) {
        // Navigator.pushNamed(context, OtpEmailResetPin.routeName);
        AppRoutes(context).push(const OtpEmail(
          use: OtpEmailUse.forgetPin,
        ));
      }

      AppUtils.handleError(
        next,
        context,
      );
    });*/

    return CustomScaffold(
      appBar: CustomAppBar(showBackButton: widget.args.isChangePin),
      showConnectionTimeout: false,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            // 'Enter your 4-digit PIN',
            style: TextStyle(
              fontFamily: "Inter",
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40.0),
          /* if (body.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: AutoSizeText(
                body,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),*/
          Expanded(
            child: Column(
              children: [
                TextField(
                  obscureText: true,
                  obscuringCharacter: '●',
                  textAlign: TextAlign.center,
                  autofocus: true,
                  controller: _pinController,
                  // showCursor: false,
                  style: const TextStyle(
                    color: AppColors.greyC4,
                    letterSpacing: 10.0,
                    fontSize: 17.0,
                  ),
                  cursorHeight: 26,
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.fromLTRB(16, 16, 16, 15),
                    counterText: '',
                  ),
                ),
                SizedBox(height: 20.0),
                Text(
                  "Forgot password?",
                  // 'Enter your 4-digit PIN',
                  style: TextStyle(
                    fontFamily: "Inter",
                    color: AppColors.greyC4,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                //if (!widget.args.isCreatePin) _resetPin(),
              ],
            ),
          ),

          // if (loadingPercentage < 100)
          //   Container(
          //     color: const Color(0xFF0A0A0D),
          //     child: Center(
          //       child: CircularProgressIndicator(
          //         value: loadingPercentage / 100.0,
          //       ),
          //     ),
          //   ),
          _buildContinueButton(),
          /*state.when(
            data: (data) => _buildContinueButton(),
            loading: () => _buildContinueButton(true),
            error: (error, stackTrace) => _buildContinueButton(),
          )*/
        ],
      ),
    );
  }

  /*  Column _resetPin() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 60.0),
          child: Align(
            alignment: Alignment.topCenter,
            child: Text(
              "Forgot account PIN?",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: ref.watch(resetPinNotifier).when(
                data: (data) => _buildResetPin(),
                loading: () => _buildResetPin(isLoading: true),
                error: (error, _) => _buildResetPin(),
              ),
        ),
      ],
    );
  }*/

  Widget _buildContinueButton([bool? loading]) {
    return CustomBnbElevatedButton(
      analyticsEventName: 'continue_with_pin_base_user',
      horizontalPadding: false,
      loading: loading ?? false,
      onPressed: () {
        if( _pinController.text.isEmpty){
          toast('Please enter a pin');
          return;
        }
        print("++++++++++++++++++++++++++++++++++++ ---------- ${LocalStorage.getPhone()}");
        ref.read(pinBaseUserNotifier.notifier).continueWithPin(
          pin: _pinController.text,
          phone:  AppConstants.countryCode + LocalStorage.getPhone(),
        );
        /*String pin = _pinController.text;
        if (pin.isEmpty) {
          toast('Please enter a pin');
          return;
        } else if (pin.length < 4) {
          toast('Please enter a valid pin');
          return;
        }
        AppRoutes(context).push( AI_CPO());*/

        /*ref.read(pinBaseUserNotifier.notifier).continueWithPin(
              pin: widget.args.isChangePin ? _oldPin : pin,
              newPin: widget.args.isChangePin ? pin : '',
              // isCreatePin: widget.args.isCreatePin,
              // otpToResetPin: widget.args.otpToResetPin,
              arguments: widget.args,
            );*/
      },
      text: 'Continue',
    );
  }

  /*  ResendCodeButton _buildResetPin({bool isLoading = false}) {
    return ResendCodeButton(
      text: 'Reset PIN',
      analyticsEventName: 'reset_pin',
      onPressed: () {
        ref.read(resetPinNotifier.notifier).resetPin();
      },
      isLoading: isLoading,
    );
  }*/

  Future<void> _handleNavigation() async {
    AppRoutes(context).pushReplacement(MyChat());
  }

  void _getTitleText() {
    if (widget.args.isChangePin) {
      text = 'Enter your current PIN';
    } else if (widget.args.otpToResetPin != null) {
      text = 'Enter your new PIN';
    } else if (widget.args.isCreatePin) {
      text = 'Create a PIN';
    } else {
      text = 'Enter your Password';
    }
  }
}

class PinBaseUserArguments {
  final bool isToActiveteSession;
  final bool isCreatePin;
  final bool isChangePin;
  final String? otpToResetPin;

  PinBaseUserArguments({
    required this.isToActiveteSession,
    required this.isCreatePin,
    this.isChangePin = false,
    this.otpToResetPin,
  });

  //copywith
}
