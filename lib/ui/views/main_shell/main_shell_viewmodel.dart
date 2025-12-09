import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class MainShellViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    if (index < 0 || index > 2) return;
    _currentIndex = index;
    rebuildUi();
  }

  void navigateToAddNotes() {
    _navigationService.navigateToAddNotesView();
  }

  void navigateToNoteDetail(String noteId) {
    // TODO: Navigate to note detail/edit page
  }
}
