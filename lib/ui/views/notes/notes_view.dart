import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';
import 'package:notelytics/ui/widgets/custom_search_bar.dart';
import 'package:notelytics/ui/widgets/note_card.dart';

import 'notes_viewmodel.dart';

class NotesView extends StackedView<NotesViewModel> {
  const NotesView({super.key});

  @override
  Widget builder(BuildContext context, NotesViewModel viewModel, Widget? child) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.02),
            _buildHeader(context, viewModel, isDark, size),
            SizedBox(height: size.height * 0.02),
            _buildSearchBar(context, viewModel, isDark, size),
            SizedBox(height: size.height * 0.015),
            _buildFilterChips(context, viewModel, isDark, size),
            SizedBox(height: size.height * 0.02),
            _buildNotesGrid(context, viewModel, isDark, size),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    NotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Notes',
                style: TextStyle(
                  fontSize: size.width * 0.07,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
                ),
              ),
              SizedBox(height: size.height * 0.005),
              Text(
                '${viewModel.filteredNotes.length} notes found',
                style: TextStyle(
                  fontSize: size.width * 0.035,
                  color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.all(size.width * 0.025),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.sort_rounded,
              color: AppColors.primary,
              size: size.width * 0.06,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(
    BuildContext context,
    NotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      child: CustomSearchBar(
        controller: viewModel.searchController,
        hintText: 'Search notes...',
        onChanged: viewModel.updateSearchQuery,
        onClear: viewModel.clearSearch,
      ),
    );
  }

  Widget _buildFilterChips(
    BuildContext context,
    NotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return SizedBox(
      height: size.height * 0.045,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        itemCount: viewModel.filterOptions.length,
        itemBuilder: (context, index) {
          final filter = viewModel.filterOptions[index];
          final isSelected = viewModel.selectedFilter == filter;
          return Padding(
            padding: EdgeInsets.only(right: size.width * 0.025),
            child: GestureDetector(
              onTap: () => viewModel.setFilter(filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.01,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : isDark
                          ? AppColors.darkSurface
                          : AppColors.lightSurface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider,
                    width: 1,
                  ),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    fontSize: size.width * 0.035,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? Colors.white
                        : isDark
                            ? AppColors.darkBody
                            : AppColors.lightBody,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotesGrid(
    BuildContext context,
    NotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    final notes = viewModel.filteredNotes;

    if (notes.isEmpty) {
      return Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.note_alt_outlined,
                size: size.width * 0.2,
                color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
              ),
              SizedBox(height: size.height * 0.02),
              Text(
                'No notes found',
                style: TextStyle(
                  fontSize: size.width * 0.045,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Text(
                viewModel.searchQuery.isNotEmpty
                    ? 'Try a different search term'
                    : 'Create your first note!',
                style: TextStyle(
                  fontSize: size.width * 0.035,
                  color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Expanded(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: size.width * 0.03,
          mainAxisSpacing: size.height * 0.015,
          childAspectRatio: 0.85,
        ),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return NoteCard(
            title: note['title'] as String,
            content: note['content'] as String,
            date: note['date'] as String,
            cardColor: Color(note['color'] as int),
            isFavorite: note['isFavorite'] as bool,
            isAI: note['isAI'] as bool,
            onTap: () => viewModel.openNote(note['id'] as String),
            onFavorite: () => viewModel.toggleFavorite(note['id'] as String),
            onDelete: () => viewModel.deleteNote(note['id'] as String),
          );
        },
      ),
    );
  }

  @override
  NotesViewModel viewModelBuilder(BuildContext context) => NotesViewModel();
}
