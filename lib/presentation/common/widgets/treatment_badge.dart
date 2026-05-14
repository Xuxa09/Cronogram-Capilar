import 'package:flutter/material.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/routine_day_model.dart';

// === Treatment Badge Widget ===
class TreatmentBadge extends StatelessWidget {
  final TreatmentType treatment;
  final bool isCompact;

  const TreatmentBadge({
    super.key,
    required this.treatment,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? AppSpacing.sm : AppSpacing.md,
        vertical: isCompact ? AppSpacing.xs : AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: treatment.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(isCompact ? 8 : 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            treatment.icon,
            color: treatment.color,
            size: isCompact ? 14 : 18,
          ),
          SizedBox(width: isCompact ? 4 : 6),
          Text(
            treatment.localizedName(context),
            style: TextStyle(
              color: treatment.color,
              fontSize: isCompact ? 12 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
