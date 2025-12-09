import 'package:flutter/widgets.dart';
import 'package:notelytics/services/authentication_service.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:notelytics/ui/widgets/flushbar.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:stacked_services/stacked_services.dart';

class ForgotPasswordViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _authService = locator<AuthenticationService>();
  Status _status = Status.idle;
  Status get status => _status;
  set status(Status value) {
    _status = value;
    notifyListeners();
  }

  TextEditingController emailController = TextEditingController();
  void sendResetLink() async {
    try {
      status = Status.busy;
      final success = await _authService.sendPasswordResetEmail(
          email: emailController.text.trim());
          _navigationService.back();
      status = Status.idle;
      if (success) {
        CustomFlushBar.success(StackedService.navigatorKey!.currentContext!,
            "Password reset link sent successfully");
      } else {
        CustomFlushBar.error(StackedService.navigatorKey!.currentContext!,
            "Failed to send password reset link");
      }
    } catch (e) {
      status = Status.idle;
      CustomFlushBar.error(
          StackedService.navigatorKey!.currentContext!, e.toString());
    }
  }

  void navigateBack() {
    _navigationService.back();
  }
}
