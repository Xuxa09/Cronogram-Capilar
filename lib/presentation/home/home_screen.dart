import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../calendar/calendar_view_model.dart';
import '../common/widgets/empty_state.dart';
import '../common/widgets/pressable_scale.dart';
import '../common/widgets/shimmer_loading.dart';
import 'home_view_model.dart';
import 'widgets/today_card.dart';
import 'widgets/weekly_progress.dart';

// === Home Screen ===
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // === Properties ===
  bool _missedDialogShown = false;

  // === Lifecycle ===
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeViewModel>().loadData();
      if (mounted) await _checkMissedProcedures();
    });
  }

  // === Missed Procedures Check ===
  Future<void> _checkMissedProcedures() async {
    if (_missedDialogShown) return;
    final calendarVm = context.read<CalendarViewModel>();
    if (!calendarVm.hasLoadedOnce) {
      await calendarVm.loadData();
    }
    final missed = calendarVm.getMissedProcedures();
    if (missed.isEmpty || !mounted) return;

    _missedDialogShown = true;
    final l10n = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _MissedProceduresDialog(
        l10n: l10n,
        missedCount: missed.length,
        onReschedule: () async {
          Navigator.of(ctx).pop();
          await calendarVm.rescheduleMissedProcedures();
          if (mounted) {
            await context.read<HomeViewModel>().loadData();
          }
        },
        onSkip: () async {
          Navigator.of(ctx).pop();
          await calendarVm.dismissAllMissed();
          if (mounted) {
            await context.read<HomeViewModel>().loadData();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: viewModel.isLoading && !viewModel.hasLoadedOnce
            ? _buildShimmer()
            : viewModel.routineData == null
                ? _buildEmptyState(l10n)
                : _buildContent(context, viewModel, l10n),
      ),
    );
  }

  // === Shimmer ===
  Widget _buildShimmer() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.lg),
          const ShimmerLoading(width: 200, height: 28),
          const SizedBox(height: AppSpacing.sm),
          const ShimmerLoading(width: 160, height: 16),
          const SizedBox(height: AppSpacing.lg),
          const ShimmerCard(height: 180),
          const SizedBox(height: AppSpacing.lg),
          const ShimmerCard(height: 140),
          const SizedBox(height: AppSpacing.lg),
          const ShimmerLoading(width: 120, height: 20),
          const SizedBox(height: AppSpacing.md),
          const ShimmerCard(height: 80),
          const SizedBox(height: AppSpacing.sm),
          const ShimmerCard(height: 80),
        ],
      ),
    );
  }

  // === Empty State ===
  Widget _buildEmptyState(AppLocalizations l10n) {
    return EmptyState(
      icon: Icons.spa_rounded,
      title: l10n.appTitle,
      subtitle: l10n.onboardingDesc1,
      actionLabel: l10n.getStarted,
      onAction: () {
        // Navigate to quiz
      },
    );
  }

  // === Content ===
  Widget _buildContent(
    BuildContext context,
    HomeViewModel viewModel,
    AppLocalizations l10n,
  ) {
    return RefreshIndicator(
      onRefresh: viewModel.loadData,
      color: AppColors.primary,
      backgroundColor: context.colors.surface,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),
            // === Header ===
            Text(
              l10n.todayRoutine,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              l10n.appTitle,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // === Today Card ===
            TodayCard(
              treatment: viewModel.todayTreatment,
              isCompleted: viewModel.isTodayCompleted,
              onMarkComplete: viewModel.markTodayComplete,
              onTap: () {
                // Navigate to tutorial
              },
            ),
            const SizedBox(height: AppSpacing.lg),

            // === Weekly Progress ===
            WeeklyProgress(
              completed: viewModel.weekProgress.completed,
              total: viewModel.weekProgress.total,
              weekDays: viewModel.weekDays,
            ),
            const SizedBox(height: AppSpacing.lg),

            // === Upcoming Section ===
            if (viewModel.upcomingDays.isNotEmpty) ...[
              Text(
                l10n.upcomingTreatments,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...viewModel.upcomingDays.map(
                (day) => _buildUpcomingItem(context, day),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  // === Upcoming Item ===
  Widget _buildUpcomingItem(BuildContext context, dynamic day) {
    final routineDay = day as dynamic;
    final date = routineDay.date as DateTime;
    final treatment = routineDay.treatment;

    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final dayName = dayNames[date.weekday - 1];
    final dateStr = '${date.day}/${date.month}';

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: PressableScale(
        onPressed: () {
          // Navigate to tutorial for this treatment
        },
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              // === Date Column ===
              SizedBox(
                width: 48,
                child: Column(
                  children: [
                    Text(
                      dayName,
                      style: TextStyle(
                        color: context.colors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dateStr,
                      style: TextStyle(
                        color: context.colors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // === Divider ===
              Container(
                width: 1,
                height: 36,
                color: context.colors.surfaceLight,
              ),
              const SizedBox(width: AppSpacing.md),

              // === Treatment Info ===
              Icon(
                treatment.icon,
                color: treatment.color,
                size: 24,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  treatment.localizedName(context),
                  style: TextStyle(
                    color: context.colors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              // === Arrow ===
              Icon(
                Icons.chevron_right_rounded,
                color: context.colors.textTertiary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// === Missed Procedures Dialog ===
class _MissedProceduresDialog extends StatelessWidget {
  final AppLocalizations l10n;
  final int missedCount;
  final VoidCallback onReschedule;
  final VoidCallback onSkip;

  const _MissedProceduresDialog({
    required this.l10n,
    required this.missedCount,
    required this.onReschedule,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final title = missedCount == 1
        ? l10n.missedSingleTitle(missedCount)
        : l10n.missedPluralTitle(missedCount);

    return Dialog(
      backgroundColor: context.colors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                color: AppColors.warning,
                size: 32,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.missedProceduresDesc,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onReschedule,
                icon: const Icon(Icons.event_repeat_rounded, size: 20),
                label: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    l10n.rescheduleAll,
                    textAlign: TextAlign.center,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: onSkip,
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.textSecondary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(l10n.skipAll),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
