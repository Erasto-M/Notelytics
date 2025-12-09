import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';

class NotesViewModel extends BaseViewModel {
  // Search
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  final TextEditingController searchController = TextEditingController();

  // Filter options
  String _selectedFilter = 'All';
  String get selectedFilter => _selectedFilter;

  final List<String> filterOptions = ['All', 'Favorites', 'AI Generated', 'Recent'];

  // Sample notes data
  List<Map<String, dynamic>> get allNotes => [
    {
      'id': '1',
      'title': 'Meeting Notes',
      'content': 'Discussed quarterly targets and upcoming product launches. Team alignment on Q2 goals.',
      'date': 'Today',
      'isFavorite': true,
      'isAI': false,
      'color': AppColors.noteBlue.value,
    },
    {
      'id': '2',
      'title': 'Project Ideas',
      'content': 'New app features: dark mode, cloud sync, AI suggestions, export options, collaboration.',
      'date': 'Yesterday',
      'isFavorite': false,
      'isAI': true,
      'color': AppColors.notePurple.value,
    },
    {
      'id': '3',
      'title': 'Shopping List',
      'content': 'Groceries: milk, bread, eggs, vegetables, fruits, coffee, snacks for the week.',
      'date': '2 days ago',
      'isFavorite': false,
      'isAI': false,
      'color': AppColors.noteGreen.value,
    },
    {
      'id': '4',
      'title': 'Book Summary',
      'content': 'Key takeaways from Atomic Habits: 1% improvement, habit stacking, environment design.',
      'date': '3 days ago',
      'isFavorite': true,
      'isAI': true,
      'color': AppColors.noteOrange.value,
    },
    {
      'id': '5',
      'title': 'Travel Plans',
      'content': 'Japan trip itinerary: Tokyo (3 days), Kyoto (2 days), Osaka (2 days). Book flights.',
      'date': '1 week ago',
      'isFavorite': true,
      'isAI': false,
      'color': AppColors.notePink.value,
    },
    {
      'id': '6',
      'title': 'Recipe Collection',
      'content': 'Favorite recipes: Pasta carbonara, Thai curry, Homemade pizza, Chocolate cake.',
      'date': '1 week ago',
      'isFavorite': false,
      'isAI': false,
      'color': AppColors.noteYellow.value,
    },
  ];

  List<Map<String, dynamic>> get filteredNotes {
    var notes = allNotes;

    // Apply filter
    switch (_selectedFilter) {
      case 'Favorites':
        notes = notes.where((note) => note['isFavorite'] == true).toList();
        break;
      case 'AI Generated':
        notes = notes.where((note) => note['isAI'] == true).toList();
        break;
      case 'Recent':
        // Already sorted by date in sample
        break;
    }

    // Apply search
    if (_searchQuery.isNotEmpty) {
      notes = notes.where((note) {
        final title = (note['title'] as String).toLowerCase();
        final content = (note['content'] as String).toLowerCase();
        final query = _searchQuery.toLowerCase();
        return title.contains(query) || content.contains(query);
      }).toList();
    }

    return notes;
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    rebuildUi();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    rebuildUi();
  }

  void clearSearch() {
    searchController.clear();
    _searchQuery = '';
    rebuildUi();
  }

  void openNote(String id) {
    // Navigate to note detail
  }

  void toggleFavorite(String id) {
    // Toggle favorite status
    rebuildUi();
  }

  void deleteNote(String id) {
    // Delete note
    rebuildUi();
  }

  void createNewNote() {
    // Navigate to create note
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
