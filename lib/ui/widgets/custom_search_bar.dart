import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final TextEditingController? controller;

  const CustomSearchBar({
    super.key,
    this.hintText = 'Search...',
    this.onChanged,
    this.onClear,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final hasText = controller?.text.isNotEmpty ?? false;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightSurface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TextStyle(
          fontSize: size.width * 0.038,
          color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: size.width * 0.038,
            color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: isDark ? AppColors.darkInactiveIcon : AppColors.lightInactiveIcon,
            size: size.width * 0.055,
          ),
          suffixIcon: hasText && onClear != null
              ? GestureDetector(
                  onTap: onClear,
                  child: Icon(
                    Icons.close_rounded,
                    color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                    size: size.width * 0.05,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: size.width * 0.04,
            vertical: size.height * 0.018,
          ),
        ),
      ),
    );
  }
}
