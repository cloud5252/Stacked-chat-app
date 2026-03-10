import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/app/app_enums.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_services/stacked_services.dart';

class SigInViewModel extends BaseViewModel {
  final Emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final auth = locator<Authentication>();
  final _navigationService = locator<NavigationService>();
  final _snackbarService = locator<SnackbarService>();
  final _chatService = locator<ChatService>();

  void navigateToRegister() {
    _navigationService.back();
  }

  void showUserAddedMessage() {
    _snackbarService.showCustomSnackBar(
      variant: SnackbarType.success,
      title: 'Success',
      message: 'User has been ad successfully! ✅',
      duration: const Duration(seconds: 3),
      onTap: (result) {
        print('Snackbar tapped!');
      },
    );
  }

  Future<void> signIn() async {
    setBusy(true);
    try {
      var result =
          await auth.signIn(Emailcontroller.text, passwordcontroller.text);

      if (result.user != null) {
        _chatService.listenChatingUsers(auth.getCurrentuser()!.uid);
        _navigationService.replaceWithHomeView();
      }
    } catch (e) {
      _snackbarService.showSnackbar(message: e.toString());
    } finally {
      setBusy(false);
    }
  }
}
