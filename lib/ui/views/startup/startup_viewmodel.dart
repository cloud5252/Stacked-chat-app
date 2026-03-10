import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final FirebaseAuth auth = FirebaseAuth.instance;
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _navigationService = locator<NavigationService>();
  final _chatService = locator<ChatService>();
  Future runStartupLogic() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final user = await FirebaseAuth.instance.authStateChanges().first;

    if (user != null) {
      _chatService.listenChatingUsers(user.uid);
      _navigationService.replaceWithHomeView();
    } else {
      _navigationService.replaceWithLogInView();
    }
  }
}
