import 'package:flutter/material.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/haptic_service.dart';
import '../../../data/models/routine_day_model.dart';
import '../../common/widgets/pressable_scale.dart';

// === Today Card Widget ===
class TodayCard extends StatefulWidget {
  final RoutineDayModel? treatment;
  final bool isCompleted;
  final VoidCallback onMarkComplete;
  final VoidCallback? onTap;

  const TodayCard({
    super.key,
    required this.treatment,
    required this.isCompleted,
    required this.onMarkComplete,
    this.onTap,
  });

  @override
  State<TodayCard> createState() => _TodayCardState();
}

class _TodayCardState extends State<TodayCard>
    with SingleTickerProviderStateMixin {
  // === Properties ===
  late final AnimationController _checkController;
  late final Animation<double> _checkScale;

  // === Lifecycle ===
  @override
  void initState() {
    super.initState();
    _checkController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _checkScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _checkController, curve: Curves.easeOutBack),
    );
    if (widget.isCompleted) {
      _checkController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(TodayCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isCompleted && !oldWidget.isCompleted) {
      _checkController.forward();
    }
  }

  @override
  void dispose() {
    _checkController.dispose();
    super.dispose();
  }

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.treatment == null) {
      return _buildRestDayCard(l10n);
    }

    return _buildTreatmentCard(context, l10n);
  }

  // === Rest Day Card ===
  Widget _buildRestDayCard(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.restDay.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.self_improvement_rounded,
            color: AppColors.restDay,
            size: 48,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.noRoutineToday,
            style: TextStyle(
              color: context.colors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // === Treatment Card ===
  Widget _buildTreatmentCard(BuildContext context, AppLocalizations l10n) {
    final treatment = widget.treatment!;
    final color = treatment.treatment.color;

    return PressableScale(
      onPressed: widget.onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Icon + Treatment Name ===
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    treatment.treatment.icon,
                    color: color,
                    size: 28,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.todayRoutine,
                        style: TextStyle(
                          color: context.colors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        treatment.treatment.localizedName(context),
                        style: TextStyle(
                          color: color,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // === View Tutorial Hint ===
            Text(
              l10n.viewTutorial,
              style: TextStyle(
                color: color.withValues(alpha: 0.7),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // === Complete Button ===
            _buildCompleteButton(l10n, color),
          ],
        ),
      ),
    );
  }

  // === Complete Button ===
  Widget _buildCompleteButton(AppLocalizations l10n, Color color) {
    return GestureDetector(
      onTap: widget.isCompleted
          ? null
          : () {
              HapticService.success();
              widget.onMarkComplete();
            },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: widget.isCompleted
              ? AppColors.success.withValues(alpha: 0.15)
              : color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.isCompleted
                ? AppColors.success.withValues(alpha: 0.3)
                : color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.isCompleted)
              ScaleTransition(
                scale: _checkScale,
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 20,
                ),
              ),
            if (widget.isCompleted) const SizedBox(width: AppSpacing.sm),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(
                widget.isCompleted ? l10n.completed : l10n.markComplete,
                key: ValueKey(widget.isCompleted),
                style: TextStyle(
                  color: widget.isCompleted ? AppColors.success : color,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
