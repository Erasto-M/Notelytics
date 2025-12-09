import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class HomeViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  // Mock stats data
  int get totalNotes => 24;
  int get todayNotes => 3;
  int get favoriteNotes => 8;
  int get aiNotes => 5;

  // Recent notes
  final List<Map<String, dynamic>> recentNotes = [
    {
      'id': '1',
      'title': 'Meeting Notes',
      'content': 'Discussed project timeline and deliverables for Q1...',
      'date': '8 Dec 2025',
      'color': 0xFFFFE0B2,
    },
    {
      'id': '2',
      'title': 'Product Ideas',
      'content': 'New feature ideas for the mobile app including...',
      'date': '7 Dec 2025',
      'color': 0xFFB2DFDB,
    },
    {
      'id': '3',
      'title': 'Shopping List',
      'content': 'Milk, Eggs, Bread, Coffee, Fruits...',
      'date': '6 Dec 2025',
      'color': 0xFFD1C4E9,
    },
    {
      'id': '4',
      'title': 'Book Summary',
      'content': 'Key takeaways from Atomic Habits by James Clear...',
      'date': '5 Dec 2025',
      'color': 0xFFFFF9C4,
    },
  ];

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  void navigateToAddNotes() {
    _navigationService.navigateToAddNotesView();
  }

  void navigateToAiNotes() {
    _navigationService.navigateToAddNotesView();
  }

  void navigateToUploadDoc() {
    _navigationService.navigateToAddNotesView();
  }

  void openNote(String noteId) {
    // TODO: Navigate to note detail
  }
}
