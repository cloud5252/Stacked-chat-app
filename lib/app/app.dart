import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';
import 'package:stacked_chat_4pp/services/Meta_service/meta_service.dart';
import 'package:stacked_chat_4pp/services/audio_service/audio_service.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_chat_4pp/ui/dialogs/confirm_action/add_user_dialog.dart';
import 'package:stacked_chat_4pp/ui/dialogs/info_alert/notice_sheet.dart';
import 'package:stacked_chat_4pp/ui/theme/theme_provider.dart';
import 'package:stacked_chat_4pp/ui/views/chat/chat_view.dart';
import 'package:stacked_chat_4pp/ui/views/home/home_view.dart';
import 'package:stacked_chat_4pp/ui/views/contact_list_tab/contact_list_view.dart';
import 'package:stacked_chat_4pp/ui/views/log_in/log_in_view.dart';
import 'package:stacked_chat_4pp/ui/views/meta/meta_view.dart';
import 'package:stacked_chat_4pp/ui/views/sign_in/sign_in_view.dart';
import 'package:stacked_chat_4pp/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked_chat_4pp/ui/dialogs/add_user/add_user_dialog.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: StartupView, initial: true),
    MaterialRoute(page: HomeView),
    MaterialRoute(page: SignInView),
    MaterialRoute(page: LogInView),
    MaterialRoute(page: ContactView),
    MaterialRoute(page: ChatView),
    MaterialRoute(page: MetaView),

    // @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: Authentication),
    LazySingleton(classType: IsarService),
    LazySingleton(classType: ChatService),
    LazySingleton(classType: ThemeProvider),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: MetaService),
    LazySingleton(classType: AudioService),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    StackedDialog(classType: AddUserDialog),
// @stacked-dialog
  ],
)
class App {}
