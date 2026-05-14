import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/tutorial_model.dart';
import '../../../data/models/routine_day_model.dart';
import '../../common/widgets/pressable_scale.dart';

// === Tutorial Card ===
class TutorialCard extends StatelessWidget {
  final TutorialModel tutorial;
  final VoidCallback onTap;

  const TutorialCard({
    super.key,
    required this.tutorial,
    required this.onTap,
  });

  // === Helpers ===
  Color _getTreatmentColor() {
    switch (tutorial.treatmentType) {
      case TreatmentType.hydration:
        return AppColors.hydration;
      case TreatmentType.nutrition:
        return AppColors.nutrition;
      case TreatmentType.reconstruction:
        return AppColors.reconstruction;
      case null:
        return AppColors.primary;
    }
  }

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final accentColor = _getTreatmentColor();

    return PressableScale(
      onPressed: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border(
            left: BorderSide(color: accentColor, width: 4),
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            // === Emoji Icon ===
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                tutorial.iconEmoji,
                style: const TextStyle(fontSize: 28),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            // === Text Content ===
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tutorial.titleKey,
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${tutorial.totalDurationMinutes} min  ·  ${tutorial.steps.length} steps',
                    style: TextStyle(
                      color: context.colors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            // === Chevron ===
            Icon(
              Icons.chevron_right_rounded,
              color: context.colors.textTertiary,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
