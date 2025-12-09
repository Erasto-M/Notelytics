import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';
import 'package:notelytics/ui/views/home/home_view.dart';
import 'package:notelytics/ui/views/notes/notes_view.dart';
import 'package:notelytics/ui/views/profile/profile_view.dart';

import 'main_shell_viewmodel.dart';

class MainShellView extends StackedView<MainShellViewModel> {
  const MainShellView({super.key});

  @override
  Widget builder(
    BuildContext context,
    MainShellViewModel viewModel,
    Widget? child,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: const [
          HomeView(),
          NotesView(),
          ProfileView(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(context, viewModel, isDark, size),
      floatingActionButton: _buildFAB(context, viewModel, isDark, size),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavBar(
    BuildContext context,
    MainShellViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      height: size.height * 0.09,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            context, viewModel, isDark, size,
            index: 0,
            icon: Icons.home_rounded,
            label: 'Home',
          ),
          _buildNavItem(
            context, viewModel, isDark, size,
            index: 1,
            icon: Icons.note_alt_rounded,
            label: 'Notes',
          ),
          SizedBox(width: size.width * 0.15), // Space for FAB
          _buildNavItem(
            context, viewModel, isDark, size,
            index: -1, // Search doesn't have a view yet
            icon: Icons.search_rounded,
            label: 'Search',
            onTap: () => viewModel.setCurrentIndex(1), // Go to notes for search
          ),
          _buildNavItem(
            context, viewModel, isDark, size,
            index: 2,
            icon: Icons.person_rounded,
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    MainShellViewModel viewModel,
    bool isDark,
    Size size, {
    required int index,
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    final isSelected = viewModel.currentIndex == index;

    return GestureDetector(
      onTap: onTap ?? () => viewModel.setCurrentIndex(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: size.width * 0.18,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.03,
                vertical: size.height * 0.008,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? AppColors.primary
                    : isDark
                        ? AppColors.darkInactiveIcon
                        : AppColors.lightInactiveIcon,
                size: size.width * 0.06,
              ),
            ),
            SizedBox(height: size.height * 0.005),
            Text(
              label,
              style: TextStyle(
                fontSize: size.width * 0.028,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? AppColors.primary
                    : isDark
                        ? AppColors.darkInactiveIcon
                        : AppColors.lightInactiveIcon,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB(
    BuildContext context,
    MainShellViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      width: size.width * 0.15,
      height: size.width * 0.15,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: viewModel.navigateToAddNotes,
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: size.width * 0.08,
        ),
      ),
    );
  }

  @override
  MainShellViewModel viewModelBuilder(BuildContext context) =>
      MainShellViewModel();
}
