import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Share/app_routes.dart';
import '../../../Share/enums.dart';
import '../../../Share/global.dart';
import '../../../Share/utils.dart';
import '../../../Share/widgets/button.dart';
import '../../../Share/widgets/custom_app_bar.dart';
import '../../../Share/widgets/custom_scaffold.dart';
import '../../../Share/widgets/generic_loading_animation.dart';
import '../../../Share/widgets/resend_code_button.dart';
import '../../../share/local_storage.dart';
import '../../account/models/user_meta_model/data.dart';
import '../../chat/chat.dart';
import '../arguments/otp_mobile_arguments.dart';
import '../provider/mobile_verify_notifier.dart';
import '../provider/resend_code_notifier.dart';
import '../repository/authentication_repository.dart';
import 'custom_pin_code.dart';
import 'otp_email.dart';

class OtpMobile extends ConsumerStatefulWidget {
  const OtpMobile({
    Key? key,
    required this.arguments,
  }) : super(key: key);
  final OtpMobileArguments arguments;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OtpEntryPhoneState();
}

class _OtpEntryPhoneState extends ConsumerState<OtpMobile> {
  final TextEditingController _textEditingController = TextEditingController();
  final AuthenticationRepository _otpRepository = AuthenticationRepository();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(resendCodeNotifier.notifier).resendCode(
        resendOtpType:ResendOtpType.mobileSignup,
        silent: true,
      );
    });

  }


  @override
  Widget build(BuildContext context) {
    ref.listen(
      resendCodeNotifier,
      (previous, next) {
        AppUtils.handleError(next, context);

        if (next is AsyncData) {
          toast('Code sent successfully');
        }
      },
    );

    ref.listen(
      mobileVerifyNotifier,
      (previous, next) {
        AppUtils.handleError(next, context);

        if (next is AsyncData) {
          _handleMobileVerificationSuccess();
        }
      },
    );

    return CustomScaffold(
      appBar: const CustomAppBar(
        showBackButton: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Mobile Verification",
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 20.0),
          Text(
            'Enter the 6-digit verification code sent to your mobile.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (widget.arguments.otpMobileUse == OtpMobileUse.signup)
            _buildBody(),

        ],
      ),
    );
  }

  Widget _buildBody() {
    final resendState = ref.watch(resendCodeNotifier);
    final mobileVerifyState = ref.watch(mobileVerifyNotifier);

    return Expanded(
      child: Column(
        children: [
          const SizedBox(height: 36.0),
          _buildPinEntryPhone(),
          const SizedBox(height: 36.0),
          Center(
            child: Column(
              children: [
                Text(
                  "Didn't receive code?",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          resendState.when(
            data: (data) => _buildResendButton(),
            loading: () => _buildResendButton(isLoading: true),
            error: (error, stack) => _buildResendButton(),
          ),
          const Spacer(),
          mobileVerifyState.when(
            data: (data) => _buildContinueButton(),
            loading: () => _buildContinueButton(true),
            error: (error, stack) => _buildContinueButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton([bool? loading]) {
    return CustomBnbElevatedButton(
      analyticsEventName: 'otp_mobile_continue',
      horizontalPadding: false,
      loading: loading ?? false,
      onPressed: _verifyMobileContinue,
      text: 'Continue',
    );
  }

  _verifyMobileContinue() {
    if (_textEditingController.text.length < 6) {
      toast('Please enter the 6 digit code');
    } else {
      ref.read(mobileVerifyNotifier.notifier).verifyMobile(
            otp: _textEditingController.text,
            arguments: widget.arguments,
          );
    }
  }

  void _handleMobileVerificationSuccess() {
    if (widget.arguments.onComplete != null) {
      widget.arguments.onComplete?.call();
      return;
    }
    LocalStorage.setIsMobileVerificationComplete(true);
    Widget screen =  OtpEmail(use: OtpEmailUse.signup);
    AppRoutes(context).push(screen);

  }

  Widget _buildResendButton({bool isLoading = false}) {
    return Center(
      child: ResendCodeButton(
        analyticsEventName: 'resend_otp_mobile',
        onPressed: () {
          ref.read(resendCodeNotifier.notifier).resendCode(
                resendOtpType:ResendOtpType.mobileSignup,
              );
        },
        isLoading: isLoading,
      ),
    );
  }

  Center _buildPinEntryPhone() {
    return Center(
      child: SizedBox(
        // width: MediaQuery.of(context).size.width * 0.75,
        child: CustomPinCode(textEditingController: _textEditingController),
      ),
    );
  }


}
