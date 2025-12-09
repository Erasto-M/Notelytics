import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/app_colors.dart';

class NoteCard extends StatelessWidget {
  final String title;
  final String content;
  final String date;
  final Color? cardColor;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onFavorite;
  final bool showActions;
  final bool isFavorite;
  final bool isAI;

  const NoteCard({
    super.key,
    required this.title,
    required this.content,
    required this.date,
    this.cardColor,
    this.onTap,
    this.onDelete,
    this.onEdit,
    this.onFavorite,
    this.showActions = false,
    this.isFavorite = false,
    this.isAI = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(size.width * 0.04),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.darkSurface2
              : cardColor?.withOpacity(0.15) ?? AppColors.lightSurface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.darkDivider : (cardColor?.withOpacity(0.3) ?? AppColors.lightDivider),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkHeading
                          : AppColors.lightHeading,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (isFavorite)
                  GestureDetector(
                    onTap: onFavorite,
                    child: Icon(
                      Icons.star_rounded,
                      size: size.width * 0.045,
                      color: Colors.amber,
                    ),
                  ),
                if (isAI) ...[
                  SizedBox(width: size.width * 0.01),
                  Icon(
                    Icons.auto_awesome_rounded,
                    size: size.width * 0.04,
                    color: Colors.purple,
                  ),
                ],
                if (showActions) ...[
                  _buildActionButton(
                    icon: Icons.edit_outlined,
                    onTap: onEdit,
                    isDark: isDark,
                    size: size,
                  ),
                  SizedBox(width: size.width * 0.01),
                  _buildActionButton(
                    icon: Icons.delete_outline,
                    onTap: onDelete,
                    isDark: isDark,
                    size: size,
                    isDelete: true,
                  ),
                ],
              ],
            ),
            SizedBox(height: size.height * 0.01),
            Expanded(
              child: Text(
                content,
                style: TextStyle(
                  fontSize: size.width * 0.032,
                  color: isDark ? AppColors.darkBody : AppColors.lightBody,
                  height: 1.4,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: size.height * 0.01),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: size.width * 0.035,
                  color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                ),
                SizedBox(width: size.width * 0.01),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: size.width * 0.028,
                    color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool isDark,
    required Size size,
    bool isDelete = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(size.width * 0.015),
        decoration: BoxDecoration(
          color: isDelete
              ? Colors.red.withOpacity(0.1)
              : (isDark ? AppColors.darkSurface : AppColors.lightSurface),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: size.width * 0.04,
          color: isDelete
              ? Colors.red
              : (isDark ? AppColors.darkFaded : AppColors.lightFaded),
        ),
      ),
    );
  }
}
