import 'package:notelytics/services/authentication_service.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _authenticationService = locator<AuthenticationService>();

  // Place anything here that needs to happen before we get into the application
  Future runStartupLogic() async {
    print("Is used logged in ? ${_authenticationService.isLoggedIn}");
    await Future.delayed(const Duration(seconds: 3));

    if (_authenticationService.isLoggedIn) {
      if (_authenticationService.isEmailVerified) {
        await _authenticationService
            .fetchCurrentUserModel(_authenticationService.currentUser?.uid ??'');
        _navigationService.replaceWithMainShellView();
      } else {
        _navigationService.replaceWithLoginView();
      }
    } else {
      _navigationService.replaceWithLoginView();
    }
  }
}

