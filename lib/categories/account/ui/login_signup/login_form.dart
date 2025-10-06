// ignore_for_file: avoid_print

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../Share/app_routes.dart';
import '../../../../Share/utils.dart';
import '../../../../Share/widgets/button.dart';
import '../../../../Share/widgets/phone_number_input_field.dart';
import '../../../../share/local_storage.dart';
import '../pin/pin_base_user.dart';
import '../providers/login_notifier.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({Key? key, this.toogleForm}) : super(key: key);
  final void Function()? toogleForm;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  String alertText = '';
  final TextEditingController _phoneNumberController = TextEditingController();

  StreamSubscription<ConnectivityResult>? subscription;

  @override
  initState() {
    super.initState();
  }

  // Be sure to cancel subscription after you are done
  @override
  dispose() {
    super.dispose();
    subscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {

    final state = ref.watch(loginNotifier);
    ref.listen(loginNotifier, (previous, next) {
      if (next is AsyncData<Widget>) {
        AppRoutes(context).push(next.value);
      }
    });
    return state.when(
      data: (Widget data) => _buildColumn(),
      loading: () => _buildColumn(loading: true),
      error: (error, stack) => _buildColumn(
        errorMessage: AppUtils.getErrorMessage(error),
      ),
    );
  }

  Column _buildColumn({bool loading = false, String? errorMessage}) {
    const alertTextStyle = TextStyle(
      fontSize: 13.0,
      height: 1.385,
      fontWeight: FontWeight.w600,
      color: Color(0xFFFF8552),
      letterSpacing: -0.08,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Center(child: Text(errorMessage ?? alertText, style: alertTextStyle)),
        const SizedBox(height: 18.0),
        PhoneNumberInputField(controller: _phoneNumberController),
        const SizedBox(height: 18.0),
        CustomElevatedButton(
          analyticsEventName: 'login',
          onPressed: () {
            print("++++++++++++++++++++++++++++++++++++ ---------- ${_phoneNumberController.text}");

            ref.read(loginNotifier.notifier).login(
              context: context,
              phoneNumber: _phoneNumberController.text,
            );

          },
          text: 'Log in',
          isLoading: loading,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Don’t have an account yet?',
              style: TextStyle(
                fontSize: 13.0,
                // height: 1.385,
                fontWeight: FontWeight.w600,
                color: Color(0xFFC4C4C4),
                letterSpacing: -0.08,
              ),
            ),
            TextButton(
              onPressed: widget.toogleForm,
              child: const Text('Signup', style: alertTextStyle),
            ),
          ],
        ),
        const SizedBox(height: 28.0),
      ],
    );
  }
}
