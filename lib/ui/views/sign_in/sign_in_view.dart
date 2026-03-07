import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/sign_in/common/sigin_button.dart';
import 'package:stacked_chat_4pp/ui/views/sign_in/common/sigin_textfield.dart';
import 'package:stacked_chat_4pp/ui/views/sign_in/sig_in_view_model.dart';

class SignInView extends StatelessWidget {
  const SignInView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SigInViewModel>.reactive(
      viewModelBuilder: () => SigInViewModel(),
      builder: (context, viewmodel, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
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
                    'Welcome back you`ve been missed!',
                    style: TextStyle(
                      fontSize: 18,
                      color: whiteColor,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SiginTextfield(
                    hinttext: 'Email',
                    obsecurtext: false,
                    controller: viewmodel.Emailcontroller,
                  ),
                  const SizedBox(height: 10),
                  SiginTextfield(
                    hinttext: 'Password',
                    obsecurtext: false,
                    controller: viewmodel.passwordcontroller,
                  ),
                  const SizedBox(height: 30),
                  SiginButton(text: 'Login', ontap: () => viewmodel.signIn()),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Not a member? ',
                        style: TextStyle(color: whiteColor, fontSize: 16),
                      ),
                      GestureDetector(
                        onTap: viewmodel.navigateToRegister,
                        child: const Text(
                          'Register now',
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
