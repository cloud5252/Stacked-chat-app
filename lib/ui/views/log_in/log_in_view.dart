import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/log_in/common/login_button.dart';
import 'package:stacked_chat_4pp/ui/views/log_in/common/login_textfield.dart';
import 'package:stacked_chat_4pp/ui/views/log_in/log_in_view_model.dart';

class LogInView extends StatelessWidget {
  const LogInView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LogInViewModel>.reactive(
      viewModelBuilder: () => LogInViewModel(),
      builder: (context, viewmodel, child) {
        return Scaffold(
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.message,
                    size: 60,
                    color: whiteColor,
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'Lets`s create account for you',
                    style: TextStyle(
                      fontSize: 18,
                      color: whiteColor,
                    ),
                  ),
                  const SizedBox(height: 30),
                  LoginTextfield(
                    hinttext: 'Name',
                    obsecurtext: false,
                    controller: viewmodel.userNamecontroller,
                  ),
                  const SizedBox(height: 10),
                  LoginTextfield(
                    hinttext: 'Email',
                    obsecurtext: false,
                    controller: viewmodel.Emailcontroller,
                  ),
                  const SizedBox(height: 10),
                  LoginTextfield(
                    hinttext: 'Password',
                    obsecurtext: false,
                    controller: viewmodel.passwordcontroller,
                  ),
                  const SizedBox(height: 10),
                  LoginTextfield(
                    hinttext: 'Confirm password',
                    obsecurtext: false,
                    controller: viewmodel.conformedpasswordcontroller,
                  ),
                  const SizedBox(height: 30),
                  LoginButton(
                      text: 'Register', ontap: () => viewmodel.register()),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Allready have an account? ',
                        style: TextStyle(
                          color: whiteColor,
                          fontSize: 16,
                        ),
                      ),
                      GestureDetector(
                        onTap: viewmodel.navigateToLogin,
                        child: const Text(
                          'Login now',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: greenColor,
                              fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
