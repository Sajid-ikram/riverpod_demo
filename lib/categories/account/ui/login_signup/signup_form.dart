// ignore_for_file: avoid_print

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../Share/app_routes.dart';
import '../../../../Share/utils.dart';
import '../../../../Share/widgets/button.dart';
import '../../../../Share/widgets/phone_number_input_field.dart';
import '../providers/create_an_account_notifier.dart';

class SignUpForm extends ConsumerStatefulWidget {
  const SignUpForm({Key? key, required this.toogleForm}) : super(key: key);
  final void Function() toogleForm;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignUpFormState();
}

class _SignUpFormState extends ConsumerState<SignUpForm> {
  final TextEditingController _numberController = TextEditingController();
  String alertText = '';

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
    //return _buildColumn();
    final state = ref.watch(createAnAccountNotifier);
    ref.listen(createAnAccountNotifier, (previous, next) {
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

  Widget _buildColumn({bool loading = false, String? errorMessage}) {
    errorMessage = errorMessage ?? alertText;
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
        Center(
          child: Text(errorMessage, style: alertTextStyle),
        ),
        const SizedBox(height: 18.0),
        PhoneNumberInputField(controller: _numberController),
        const SizedBox(height: 18.0),
        CustomElevatedButton(
          analyticsEventName: 'create_account',
          onPressed: () async {
            ref.read(createAnAccountNotifier.notifier).signup(
              phoneNumber: _numberController.text,
              context: context,
            );
          },
          text: 'Create an account',
          isLoading: loading,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Have an account?',
              style: TextStyle(
                fontSize: 13.0,
                height: 1.385,
                fontWeight: FontWeight.w600,
                color: Color(0xFFC4C4C4),
                letterSpacing: -0.08,
              ),
            ),
            TextButton(
              onPressed: widget.toogleForm,
              child: const Text('Login', style: alertTextStyle),
            ),
          ],
        ),
        SizedBox(
          height: 28,
          child: TextButton(
            onPressed: () {

            },
            child: Text(
              'By signing up you agree to our terms & conditions',
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(
                fontSize: 10.0,
                color: const Color(0xFF979797),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
