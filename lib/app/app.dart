import 'package:notelytics/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:notelytics/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:notelytics/ui/views/home/home_view.dart';
import 'package:notelytics/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:notelytics/services/local_storage_service.dart';
import 'package:notelytics/services/cloud_sync_service.dart';
import 'package:notelytics/services/a_service.dart';
import 'package:notelytics/services/document_extractor_service.dart';
import 'package:notelytics/services/connectivity_service.dart';
import 'package:notelytics/services/authentication_service.dart';
import 'package:notelytics/ui/views/auth/forgot_password/forgot_password_view.dart';
import 'package:notelytics/ui/views/auth/register/register_view.dart';
import 'package:notelytics/ui/views/auth/login/login_view.dart';
import 'package:notelytics/ui/views/add_notes/add_notes_view.dart';
import 'package:notelytics/ui/views/profile/profile_view.dart';
import 'package:notelytics/ui/views/notes/notes_view.dart';
import 'package:notelytics/ui/views/main_shell/main_shell_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: StartupView, initial: true),
    MaterialRoute(page: MainShellView),
    MaterialRoute(page: HomeView),
    MaterialRoute(page: RegisterView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: ForgotPasswordView),
    MaterialRoute(page: AddNotesView),
    MaterialRoute(page: ProfileView),
    MaterialRoute(page: NotesView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: LocalStorageService),
    LazySingleton(classType: CloudSyncService),
    LazySingleton(classType: AService),
    LazySingleton(classType: DocumentExtractorService),
    LazySingleton(classType: ConnectivityService),
    LazySingleton(classType: AuthenticationService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
