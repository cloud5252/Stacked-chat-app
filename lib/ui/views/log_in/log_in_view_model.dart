import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_services/stacked_services.dart';

class LogInViewModel extends BaseViewModel {
  // Services ko locator se lein
  final TextEditingController Emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController conformedpasswordcontroller =
      TextEditingController();
  final TextEditingController userNamecontroller = TextEditingController();
  final _navigationService = locator<NavigationService>();
  final _dialogService = locator<DialogService>();
  final _auth = locator<Authentication>();

  void navigateToLogin() {
    _navigationService.navigateToSignInView();
  }

  void register() async {
    if (passwordcontroller.text.isEmpty) return;

    if (conformedpasswordcontroller.text == passwordcontroller.text) {
      setBusy(true);
      try {
        await _auth.createdAccount(
          userNamecontroller.text,
          Emailcontroller.text,
          passwordcontroller.text,
        );

        await Future.delayed(const Duration(milliseconds: 500));

        _navigationService.replaceWithHomeView();
      } catch (e) {
        await _dialogService.showDialog(
            title: 'Error', description: e.toString());
      } finally {
        setBusy(false);
      }
    } else {
      await _dialogService.showDialog(
          title: 'Error', description: 'Passwords do not Match!');
    }
  }
}
