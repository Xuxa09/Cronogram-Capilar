import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/routine_day_model.dart';

// === Weekly Progress Widget ===
class WeeklyProgress extends StatelessWidget {
  final int completed;
  final int total;
  final List<({RoutineDayModel? day, bool isCompleted})> weekDays;

  const WeeklyProgress({
    super.key,
    required this.completed,
    required this.total,
    required this.weekDays,
  });

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final percent = total > 0 ? completed / total : 0.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === Title ===
          Text(
            l10n.weeklyProgress,
            style: TextStyle(
              color: context.colors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // === Progress Ring + Text ===
          Row(
            children: [
              CircularPercentIndicator(
                radius: 44,
                lineWidth: 8,
                percent: percent.clamp(0.0, 1.0),
                center: Text(
                  '$completed/$total',
                  style: TextStyle(
                    color: context.colors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                progressColor: AppColors.primary,
                backgroundColor: context.colors.surfaceLight,
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
                animationDuration: 600,
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.completedOf(completed, total),
                      style: TextStyle(
                        color: context.colors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.weeklyProgress,
                      style: TextStyle(
                        color: context.colors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // === Week Day Dots ===
          _buildWeekDots(context),
        ],
      ),
    );
  }

  // === Week Dots — single row of 7 ===
  Widget _buildWeekDots(BuildContext context) {
    final now = DateTime.now();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(7, (i) => _buildDayDot(context, i, now)),
    );
  }

  Widget _buildDayDot(BuildContext context, int index, DateTime now) {
    const dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final entry = index < weekDays.length ? weekDays[index] : null;
    final dayModel = entry?.day;
    final isDone = entry?.isCompleted ?? false;
    final isToday = (index + 1) == now.weekday;

    Color dotColor;
    if (isDone) {
      dotColor = dayModel?.treatment.color ?? AppColors.primary;
    } else if (dayModel != null) {
      dotColor = dayModel.treatment.color.withValues(alpha: 0.3);
    } else {
      dotColor = context.colors.surfaceLight;
    }

    return Column(
      children: [
        Text(
          dayLabels[index],
          style: TextStyle(
            color: isToday
                ? context.colors.textPrimary
                : context.colors.textTertiary,
            fontSize: 11,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: isToday ? 14 : 10,
          height: isToday ? 14 : 10,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
            border: isToday
                ? Border.all(color: context.colors.textPrimary, width: 2)
                : null,
            boxShadow: isDone
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
        ),
      ],
    );
  }
}
