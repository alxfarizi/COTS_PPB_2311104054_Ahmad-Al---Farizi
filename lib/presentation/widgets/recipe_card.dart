import 'package:flutter/material.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';
import '../../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback? onTap;

  const RecipeCard({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            // Food image
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _getCategoryColor(recipe.category).withAlpha(51),
                borderRadius: BorderRadius.circular(AppSpacing.sm),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.sm),
                child: recipe.hasImage
                    ? Image.asset(
                        recipe.imagePath,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      )
                    : Icon(
                        _getCategoryIcon(recipe.category),
                        color: _getCategoryColor(recipe.category),
                        size: 28,
                      ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            // Recipe info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: AppTypography.section,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    recipe.category,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(recipe.estimatedTime, style: AppTypography.caption),
                ],
              ),
            ),
            // Arrow icon
            const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Sarapan':
        return Colors.orange;
      case 'Makan Siang':
        return Colors.green;
      case 'Makan Malam':
        return Colors.purple;
      case 'Dessert':
        return Colors.pink;
      default:
        return AppColors.primary;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Sarapan':
        return Icons.free_breakfast;
      case 'Makan Siang':
        return Icons.lunch_dining;
      case 'Makan Malam':
        return Icons.dinner_dining;
      case 'Dessert':
        return Icons.cake;
      default:
        return Icons.restaurant;
    }
  }
}
