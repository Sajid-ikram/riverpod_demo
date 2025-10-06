import 'package:flutter/material.dart';
import '../../../../share/local_storage.dart';
import 'animated_cards.dart';
import 'login_form.dart';
import 'signup_form.dart';

class LoginSignupScreen extends StatefulWidget {
  const LoginSignupScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<LoginSignupScreen> createState() => _LoginSignupScreenState();
}

class _LoginSignupScreenState extends State<LoginSignupScreen> {
  bool _signupForm = LocalStorage.getIsReturningUser() == false;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final notch = MediaQuery.of(context).padding.top;
    final height = size.height - notch * 1.6;

    return GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Scaffold(
          body: SingleChildScrollView(
            child: SafeArea(
              child: Container(
                height: height,
                padding: const EdgeInsets.fromLTRB(35.0, 40.0, 35.0, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AspectRatio(
                      aspectRatio: 1 / 0.7,
                      child: AnimatedCards(
                        debitInFront: true,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Welcome to Finz',
                            style: Theme.of(context).textTheme.displayLarge),
                        const SizedBox(height: 18.0),
                        Text(
                          "AI CFO on a card. Predicts cash flow,\n automates credit and optimizes spend.",
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 1200),
                          reverseDuration: const Duration(milliseconds: 350),
                          switchInCurve: Curves.easeInOutQuart,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) {
                            return SlideTransition(
                              position: Tween<Offset>(
                                  begin: const Offset(0, 0.03),
                                  end: const Offset(0, 0))
                                  .animate(animation),
                              child: FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                            );
                          },
                          child: _signupForm
                              ? SignUpForm(toogleForm: _toogleForm)
                              : LoginForm(toogleForm: _toogleForm),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void _toogleForm() {
    setState(() {
      _signupForm = !_signupForm;
    });
  }
}
