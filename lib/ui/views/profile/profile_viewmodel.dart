import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:notelytics/models/user_model.dart';
import 'package:notelytics/services/authentication_service.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class ProfileViewModel extends BaseViewModel {
  final _authService = locator<AuthenticationService>();
  final _navigationService = locator<NavigationService>();
  Status _status = Status.idle;
  Status get status => _status;
  set status(Status value) {
    _status = value;
    notifyListeners();
  }

  // User info
  UserModel get userModel => _authService.currentUserModel!;
  String get userName => userModel.fullName ?? 'Unknown';
  String get userEmail => userModel.email;
  String? get userPhotoUrl => "";

  // Stats
  int get totalNotes => 42;
  int get totalFavorites => 12;
  int get aiGeneratedNotes => 8;
  String get memberSince =>
      '${userModel.createdAt.month}/${userModel.createdAt.year}';

  // Settings
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;

  bool _cloudSyncEnabled = true;
  bool get cloudSyncEnabled => _cloudSyncEnabled;

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    rebuildUi();
  }

  void toggleNotifications(bool value) {
    _notificationsEnabled = value;
    rebuildUi();
  }

  void toggleCloudSync(bool value) {
    _cloudSyncEnabled = value;
    rebuildUi();
  }

  void editProfile() {
    // Navigate to edit profile
  }

  void openPrivacyPolicy() {
    // Open privacy policy
  }

  void openTermsOfService() {
    // Open terms of service
  }

  void openHelp() {
    // Open help & support
  }

  void rateApp() {
    // Rate app
  }

  Future<void> logout() async {
    status = Status.busy;
    await Future.delayed(const Duration(milliseconds: 500));
    await _authService.logoutUser().then((value) async {
      await _navigationService.replaceWithLoginView();
    });
    status = Status.idle;
    // Navigate to login
  }

  Future<void> deleteAccount() async {
    // Show confirmation dialog and delete account
  }
}
