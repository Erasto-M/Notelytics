import 'package:flutter/material.dart';
import 'package:notelytics/services/authentication_service.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:notelytics/ui/widgets/flushbar.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class RegisterViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _authService = locator<AuthenticationService>();

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  bool _obscureConfirmPassword = true;
  bool get obscureConfirmPassword => _obscureConfirmPassword;

  bool _termsAccepted = false;
  bool get termsAccepted => _termsAccepted;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    rebuildUi();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    rebuildUi();
  }

  void toggleTermsAccepted() {
    _termsAccepted = !_termsAccepted;
    rebuildUi();
  }

  void register() {
    // TODO: Implement register logic
    _navigationService.replaceWithMainShellView();
  }

  void navigateToLogin() {
    _navigationService.back();
  }

  void navigateBack() {
    _navigationService.back();
  }

  Status _status = Status.idle;
  Status get status => _status;
  set status(Status value) {
    _status = value;
    notifyListeners();
  }

// Controllers here
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  Future<void> createUser() async {
    try {
      status = Status.busy;
      bool success = await _authService.signUpUser(
          email: emailController.text, password: passwordController.text,
          fullName: fullNameController.text,
          );
      status = Status.idle;
      if (success) {
        CustomFlushBar.success(StackedService.navigatorKey!.currentContext!,
            "User registered successfully");
        _navigationService.replaceWithLoginView();
      } else {
        CustomFlushBar.error(StackedService.navigatorKey!.currentContext!,
            "User registration failed");
        _navigationService.replaceWithLoginView();
      }
    } catch (e) {
      status = Status.idle;
      CustomFlushBar.error(
          StackedService.navigatorKey!.currentContext!, e.toString());
    }
  }
}
