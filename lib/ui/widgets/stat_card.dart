import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/app_colors.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightSurface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(size.width * 0.025),
            decoration: BoxDecoration(
              color: (iconColor ?? AppColors.primary).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: iconColor ?? AppColors.primary,
              size: size.width * 0.055,
            ),
          ),
          SizedBox(height: size.height * 0.015),
          Text(
            value,
            style: TextStyle(
              fontSize: size.width * 0.055,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
            ),
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            title,
            style: TextStyle(
              fontSize: size.width * 0.032,
              color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
            ),
          ),
        ],
      ),
    );
  }
}
