import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Share/app_routes.dart';
import '../../../Share/enums.dart';
import '../../../Share/global.dart';
import '../../../Share/widgets/button.dart';
import '../../../Share/widgets/custom_app_bar.dart';
import '../../../Share/widgets/custom_scaffold.dart';
import '../../../Share/widgets/resend_code_button.dart';
import '../../../share/local_storage.dart';
import '../../../share/utils.dart';
import '../provider/email_verify_notifier.dart';
import '../provider/resend_code_notifier.dart';
import 'custom_pin_code.dart';

class OtpEmail extends ConsumerStatefulWidget {
  const OtpEmail({
    Key? key,
    required this.use,
  }) : super(key: key);
  final OtpEmailUse use;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OtpEntryPhoneState();
}

class _OtpEntryPhoneState extends ConsumerState<OtpEmail> {
  final TextEditingController _textEditingController = TextEditingController();
  final String email = LocalStorage.getEmail();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(resendCodeNotifier.notifier).resendCode(
        resendOtpType: ResendOtpType.email,
        email: email,
        silent: true,
      );
    });

  }

  @override
  Widget build(BuildContext context) {
    ref.listen(emailVerifyNotifier, (previous, next) {
      AppUtils.handleError(
        next,
        context,
      );
      if (next is AsyncData<Widget>) {
        switch (widget.use) {
          case OtpEmailUse.signup:
          case OtpEmailUse.authorizedUser:
            LocalStorage.setIsEmailVerificationComplete(true);
            AppRoutes(context).pushAndRemoveUntil(next.value);

            break;
          case OtpEmailUse.forgetPin:
            AppRoutes(context).push(next.value);
            break;
        }
      }
    });
    return CustomScaffold(
        showConnectionTimeout: false,
        appBar: CustomAppBar(
          showBackButton: widget.use == OtpEmailUse.forgetPin,
        ),
        body: _buildOtpEntry());
  }

  Widget _buildOtpEntry() {
    final state = ref.watch(resendCodeNotifier);
    ref.listen(resendCodeNotifier, (previous, next) {
      AppUtils.handleError(
        next,
        context,
      );
      next.when(
        data: (resendMessage) {
          toast(resendMessage);


        },
        loading: () {
          // Optional: handle loading state
        },
        error: (err, stack) {
          // Error is already handled in handleError, or you can do extra here
        },
      );

    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Please verify your email',
          style: Theme.of(context).textTheme.displayLarge,
        ),
        const SizedBox(height: 20.0),
        Text(
          'Enter the 6-digit verification code sent to $email.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 36.0),
        Center(
          child: CustomPinCode(textEditingController: _textEditingController),
        ),
        const SizedBox(height: 36.0),
        Center(
          child: Column(
            children: [
              Text(
                "Didn't receive code?",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              state.when(
                data: (data) => _buildResendCodeButton(email),
                loading: () => _buildResendCodeButton(email, isLoading: true),
                error: (error, _) => _buildResendCodeButton(email),
              ),
            ],
          ),
        ),
        const Spacer(),
        ref.watch(emailVerifyNotifier).when(
              data: (data) => _buildContinueButton(),
              loading: () => _buildContinueButton(true),
              error: (error, _) => _buildContinueButton(),
            ),
      ],
    );
  }

  CustomBnbElevatedButton _buildContinueButton([bool loading = false]) {
    return CustomBnbElevatedButton(
      analyticsEventName: 'otp_email_continue',
      loading: loading,
      horizontalPadding: false,
      onPressed: () {
        ref.read(emailVerifyNotifier.notifier).verifyEmail(
              otp: _textEditingController.text,
            );
      },
      text: 'Continue',
    );
  }

  ResendCodeButton _buildResendCodeButton(String email,
      {bool isLoading = false}) {
    return ResendCodeButton(
      analyticsEventName: 'resend_otp_email',
      onPressed: () {
        ref
            .read(resendCodeNotifier.notifier)
            .resendCode(resendOtpType: ResendOtpType.email, email: email);
      },
      isLoading: isLoading,
    );
  }
}
