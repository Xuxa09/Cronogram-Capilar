import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/routine_day_model.dart';

// === Day Cell Widget ===
class DayCell extends StatelessWidget {
  final DateTime day;
  final bool isToday;
  final bool isSelected;
  final bool isOutside;
  final TreatmentType? treatment;
  final bool isCompleted;

  const DayCell({
    super.key,
    required this.day,
    this.isToday = false,
    this.isSelected = false,
    this.isOutside = false,
    this.treatment,
    this.isCompleted = false,
  });

  // === Treatment Dot Color ===
  Color? get _dotColor {
    if (treatment == null) return null;
    return treatment!.color;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: _backgroundColor(context),
            borderRadius: BorderRadius.circular(12),
            border: _border,
          ),
          child: _buildContent(context),
        ),
      ),
    );
  }

  // === Content ===
  Widget _buildContent(BuildContext context) {
    return Stack(
        alignment: Alignment.center,
        children: [
          // === Day Content ===
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // === Day Number ===
              Text(
                '${day.day}',
                style: TextStyle(
                  color: _textColor(context),
                  fontSize: 14,
                  fontWeight:
                      isToday || isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
              const SizedBox(height: 2),
              // === Treatment Dot ===
              if (_dotColor != null)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isOutside
                        ? _dotColor!.withValues(alpha: 0.3)
                        : _dotColor,
                    shape: BoxShape.circle,
                  ),
                )
              else
                const SizedBox(height: 6),
            ],
          ),
          // === Completed Overlay ===
          if (isCompleted)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
        ],
      );
  }

  // === Helpers ===
  Color _backgroundColor(BuildContext context) {
    if (isSelected) return AppColors.primary.withValues(alpha: 0.18);
    if (isToday) return context.colors.textSecondary.withValues(alpha: 0.25);
    return Colors.transparent;
  }

  Border? get _border {
    if (isSelected) {
      return Border.all(
        color: AppColors.primary.withValues(alpha: 0.5),
        width: 1.5,
      );
    }
    return null;
  }

  Color _textColor(BuildContext context) {
    if (isSelected) return AppColors.primary;
    if (isOutside) return context.colors.textTertiary;
    if (isToday) return context.colors.textSecondary;
    return context.colors.textPrimary;
  }
}
