import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/app_colors.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: size.height * 0.08,
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(
                context: context,
                icon: Icons.home_rounded,
                label: 'Home',
                index: 0,
                isDark: isDark,
                size: size,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.note_alt_rounded,
                label: 'Notes',
                index: 1,
                isDark: isDark,
                size: size,
              ),
              _buildAddButton(context, size),
              _buildNavItem(
                context: context,
                icon: Icons.search_rounded,
                label: 'Search',
                index: 2,
                isDark: isDark,
                size: size,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.person_rounded,
                label: 'Profile',
                index: 3,
                isDark: isDark,
                size: size,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required int index,
    required bool isDark,
    required Size size,
  }) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.03,
          vertical: size.height * 0.01,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: size.width * 0.065,
              color: isSelected
                  ? AppColors.primary
                  : (isDark
                      ? AppColors.darkInactiveIcon
                      : AppColors.lightInactiveIcon),
            ),
            SizedBox(height: size.height * 0.004),
            Text(
              label,
              style: TextStyle(
                fontSize: size.width * 0.028,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? AppColors.darkFaded : AppColors.lightFaded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton(BuildContext context, Size size) {
    return GestureDetector(
      onTap: () => onTap(4), // Special index for add
      child: Container(
        width: size.width * 0.14,
        height: size.width * 0.14,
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
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: size.width * 0.07,
        ),
      ),
    );
  }
}
