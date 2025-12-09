import 'package:flutter/material.dart';
import 'package:notelytics/services/authentication_service.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:notelytics/ui/widgets/flushbar.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class LoginViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _authService = locator<AuthenticationService>();

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    rebuildUi();
  }

  Status _status = Status.idle;
  Status get status => _status;
  set status(Status value) {
    _status = value;
    notifyListeners();
  }

  // controllers
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Future<void> loginFunc() async {
    try {
      status = Status.busy;
      bool success = await _authService.loginUser(
          email: emailController.text, password: passwordController.text);
      if (success) {
        status = Status.idle;
        CustomFlushBar.success(
            StackedService.navigatorKey!.currentContext!, "Login successful");
        _navigationService.replaceWithMainShellView();
      } else {
        status = Status.idle;
        CustomFlushBar.error(
            StackedService.navigatorKey!.currentContext!, "Login failed");
      }
    } catch (e) {
      status = Status.idle;
      CustomFlushBar.error(
          StackedService.navigatorKey!.currentContext!, e.toString());
    }
  }

  void navigateToRegister() {
    _navigationService.navigateToRegisterView();
  }

  void navigateToForgotPassword() {
    _navigationService.navigateToForgotPasswordView();
  }
}
