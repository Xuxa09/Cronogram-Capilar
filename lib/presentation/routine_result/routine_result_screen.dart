import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/routine_day_model.dart';
import '../common/widgets/treatment_badge.dart';
import '../../core/l10n/app_localizations.dart';

// === Routine Result Screen ===
class RoutineResultScreen extends StatefulWidget {
  final RoutineData routineData;
  final VoidCallback onStart;

  const RoutineResultScreen({
    super.key,
    required this.routineData,
    required this.onStart,
  });

  @override
  State<RoutineResultScreen> createState() => _RoutineResultScreenState();
}

class _RoutineResultScreenState extends State<RoutineResultScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final AnimationController _slideController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final week1 = _getFirstWeekDays();

    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                children: [
                  const Spacer(flex: 1),
                  _buildHeader(l10n),
                  const SizedBox(height: AppSpacing.xl),
                  _buildWeekPreview(context, week1),
                  const SizedBox(height: AppSpacing.xl),
                  _buildLegend(context),
                  const Spacer(flex: 2),
                  _buildStartButton(l10n),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // === Widgets ===
  Widget _buildHeader(AppLocalizations l10n) {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          color: AppColors.secondary,
          size: 72,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.routineReady,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: context.colors.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.routineReadyDesc,
          style: TextStyle(
            fontSize: 16,
            color: context.colors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildWeekPreview(BuildContext context, List<RoutineDayModel> days) {
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Week 1',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (index) {
              final dayMatch = days.where((d) => d.date.weekday == index + 1);
              final treatment =
                  dayMatch.isNotEmpty ? dayMatch.first.treatment : null;
              return Column(
                children: [
                  Text(
                    weekdays[index],
                    style: TextStyle(
                      fontSize: 12,
                      color: context.colors.textTertiary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: treatment != null
                          ? treatment.color.withValues(alpha: 0.2)
                          : context.colors.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: treatment != null
                        ? Icon(treatment.icon, size: 18, color: treatment.color)
                        : Icon(Icons.remove, size: 14,
                            color: context.colors.textTertiary),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: TreatmentType.values.map((type) {
        return TreatmentBadge(treatment: type, isCompact: true);
      }).toList(),
    );
  }

  Widget _buildStartButton(AppLocalizations l10n) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: widget.onStart,
        child: Text(l10n.startRoutine),
      ),
    );
  }

  // === Helpers ===
  List<RoutineDayModel> _getFirstWeekDays() {
    if (widget.routineData.days.isEmpty) return [];
    final firstDate = widget.routineData.days.first.date;
    final weekStart = firstDate.subtract(Duration(days: firstDate.weekday - 1));
    return widget.routineData.getForWeek(weekStart);
  }
}
