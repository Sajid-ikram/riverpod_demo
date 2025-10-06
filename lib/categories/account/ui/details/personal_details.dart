import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import '../../../../Share/app_routes.dart';
import '../../../../Share/constants.dart';
import '../../../../Share/widgets/button.dart';
import '../../../../Share/widgets/custom_app_bar.dart';
import '../../../../Share/widgets/custom_scaffold.dart';
import '../../../../share/utils.dart';
import '../../../../share/validator.dart';
import '../../../../share/widgets/custom_text_input_field.dart';
import '../providers/personal_details_notifier.dart';

class PersonalDetails extends ConsumerStatefulWidget {
  const PersonalDetails({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PersonalDetailsState();
}

class _PersonalDetailsState extends ConsumerState<PersonalDetails> {
  DateTime? _dateOfBirth;

  //final bool _premium = true;
  final bool _premium = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(personalDetailsNotifier);

    ref.listen(personalDetailsNotifier, (previous, next) {
      if (next is AsyncData<Widget>) {
        AppRoutes(context).push(next.value);
      }
      AppUtils.handleError(next, context);
    });

    return CustomScaffold(
      showConnectionTimeout: false,
      appBar: const CustomAppBar(showBackButton: false),

      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'More details from you',
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 20.0),
              Text(
                'Enter your full name as it appears on your government issued ID.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20.0),
              CustomTextFormField(
                controller: _firstNameController,
                title: 'First name',
                validator: (value) => Validator.nameValidate(name: value),
              ),
              const SizedBox(height: 18.0),
              CustomTextFormField(
                title: 'Last name',
                controller: _lastNameController,
                validator: (value) => Validator.lastNameValidate(name: value),
              ),
              const SizedBox(height: 18.0),

              CustomTextFormField(
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
                title: 'Email',
                textInputAction: TextInputAction.done,
                validator: (value) => Validator.emailValidate(email: value),
              ),
              const SizedBox(height: 18.0),

              CustomTextFormField(
                title: 'Password',
                controller: _passwordController,
                isPassword: true,
                validator:
                    (value) => Validator.passwordValidate(password: value),
              ),
              const SizedBox(height: 18.0),

              CustomTextFormField(
                title: 'Confirm Password',
                controller: _confirmPasswordController,
                validator:
                    (value) => Validator.confirmPasswordValidate(
                      confirmPassword: value,
                      password: _passwordController.text,
                    ),
              ),

              const SizedBox(height: 32.0),
              // if (!isCorporate)
              // CustomSwitchListTile(
              //     value: _premium,
              //     onChanged: (value) {
              //       setState(() {
              //         _premium = value;
              //       });
              //     },
              //     title: 'Get 90 days of Free Premium'),
              // Spacer(),
              _buildContinueButton(),
            ],
          ),
        ),
      ),
    );
  }

  CustomElevatedButton _buildContinueButton({bool loading = false}) {
    return CustomElevatedButton(
      analyticsEventName: 'continue_personal_details',
      text: "Continue",
      isDisabled: false,

      onPressed: () async {
        print('Continue button pressed ++++++++++++++++');
        if (_formKey.currentState?.validate() == false) {
          return;
        }
        final Box _box = Hive.box(HiveConstants.hiveBox);

        var phone = await _box.get(HiveConstants.phoneNoKey);

        print('Phone number from Hive --------------------- : ${AppConstants.countryCode}');
        print('Phone number from Hive --------------------- : ${AppConstants.countryCode + phone}');



        final body = {
          "email": _emailController.text,
          "password": _passwordController.text,
          "first_name": _firstNameController.text,
          "last_name": _lastNameController.text,
          "phone": AppConstants.countryCode + phone,
        };

        ref
            .read(personalDetailsNotifier.notifier)
            .continuePersonalDetails(body: body);
      },
      backgroundColor: Color(0xff3F3F46),
      textColor: Colors.white,
      isLoading: loading,
    );
    /*  return CustomBnbElevatedButton(
      analyticsEventName: 'continue_personal_details',
      text: 'Continue',
      loading: loading,
      backgroundColor: Colors.white,
      onPressed: () {
      */ /*  if (_formKey.currentState?.validate() == false) {
          return;
        }
        UserType userType = _premium ? UserType.root : UserType.base;

        LocalStorage.setUserType(userType);
        final model = PersonalDetailsModel(
          dateOfBirth: _dateOfBirthController.text,
          email: _emailController.text,
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          mobileNumber: LocalStorage.getPhone(),
          userType: userType.name,
        );
        bool corporate = AppConfig.of(context).isCorporate;
        ref.read(personalDetailsNotifier.notifier).continuePersonalDetails(
              model: model,
              companyPosition: corporate ? _selectedCompanyPosition : null,
            );*/ /*
      },
    );*/
  }
}
