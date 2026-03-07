import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_services/stacked_services.dart';

class HomeViewModel extends BaseViewModel {
  final auth = locator<Authentication>();
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final navigationService = locator<NavigationService>();
  final chatService = locator<ChatService>();

  String? get currentUserEmail => auth.getCurrentuser()?.email;
  List<Contact> contacts = [];

  logOut() async {
    await auth.logOut();
    await navigationService.clearStackAndShow(Routes.logInView);
  }

  void onMetaAiTap() {
    // Meta AI screen pe navigate karo
  }
  int currentIndex = 0;
  void setIndex(int index) {
    currentIndex = index;
    rebuildUi();
  }

  bool isSearching = false;
  String searchQuery = '';

  void onSearchTap() {
    isSearching = true;
    rebuildUi();
  }

  void onSearchClose() {
    isSearching = false;
    searchQuery = '';
    rebuildUi();
  }

  void onSearchChanged(String value) {
    searchQuery = value;
    rebuildUi();
  }

  void navigateToAddContact() {
    navigationService.navigateTo(Routes.contactView);
  }
  void navigateToMetaView() {
    navigationService.navigateTo(Routes.metaView);
  }

  void onMenuSelected(String value) {
    switch (value) {
      case 'Advertise':
        // navigationService.navigateToNewGroupView();
        break;
      case 'Business broadcasts':
        // navigationService.navigateToNewGroupView();
        break;
      case 'Communities':
        // navigationService.navigateToNewGroupView();
        break;
      case 'Label':
        // navigationService.navigateToNewGroupView();
        break;
      case 'Linked devices':
        // navigationService.navigateTo(Routes.contactView);
        break;
      case 'starred':
        // navigationService.navigateTo(Routes.contactView);

        break;
      case 'settings':
        // navigationService.navigateTo(Routes.contactView);

        break;
    }
  }

  void navigatorPop() {
    navigationService.back();
  }
}
