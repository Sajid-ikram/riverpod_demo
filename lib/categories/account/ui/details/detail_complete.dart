import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Share/app_routes.dart';
import '../../../../Share/colors.dart';
import '../../../../Share/enums.dart';
import '../../../../Share/widgets/button.dart';
import '../../../authentication/arguments/otp_mobile_arguments.dart';
import '../../../authentication/ui/otp_mobile.dart';

class DetailCompletePage extends StatelessWidget {
  const DetailCompletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(35, 120, 35, 35),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text("Your account has been setup", style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),),
              Image(
                image: const AssetImage('assets/images/icons/green_tick.png'),
                width: 80,
                height: 80,
              ),
              CustomElevatedButton(
                analyticsEventName: 'continue_after_personal_details',
                text: "Continue",
                isDisabled: false,

                onPressed: () async {
                  AppRoutes(context).push(
                    OtpMobile(
                      arguments: OtpMobileArguments(
                        otpMobileUse: OtpMobileUse.signup,
                      ),
                    ),
                  );
                },
                backgroundColor: AppColors.primary,
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
