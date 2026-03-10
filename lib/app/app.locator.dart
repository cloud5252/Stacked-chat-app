// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedLocatorGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs, implementation_imports, depend_on_referenced_packages

import 'package:stacked_services/src/bottom_sheet/bottom_sheet_service.dart';
import 'package:stacked_services/src/dialog/dialog_service.dart';
import 'package:stacked_services/src/navigation/navigation_service.dart';
import 'package:stacked_services/src/snackbar/snackbar_service.dart';
import 'package:stacked_shared/stacked_shared.dart';

import '../services/FB_Auth/Authentication.dart';
import '../services/Isar_Auth/Isar_service.dart';
import '../services/Meta_service/meta_service.dart';
import '../services/audio_service/audio_service.dart';
import '../services/chat_service/chat_service.dart';
import '../ui/theme/theme_provider.dart';

final locator = StackedLocator.instance;

Future<void> setupLocator({
  String? environment,
  EnvironmentFilter? environmentFilter,
}) async {
// Register environments
  locator.registerEnvironment(
      environment: environment, environmentFilter: environmentFilter);

// Register dependencies
  locator.registerLazySingleton(() => BottomSheetService());
  locator.registerLazySingleton(() => DialogService());
  locator.registerLazySingleton(() => NavigationService());
  locator.registerLazySingleton(() => Authentication());
  locator.registerLazySingleton(() => IsarService());
  locator.registerLazySingleton(() => ChatService());
  locator.registerLazySingleton(() => ThemeProvider());
  locator.registerLazySingleton(() => SnackbarService());
  locator.registerLazySingleton(() => MetaService());
  locator.registerLazySingleton(() => AudioService());
}
