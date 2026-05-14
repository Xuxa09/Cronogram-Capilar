import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/routine_day_model.dart';
import '../../data/services/tutorial_data_service.dart';
import '../common/widgets/empty_state.dart';
import '../common/widgets/shimmer_loading.dart';
import '../common/widgets/treatment_badge.dart';
import '../home/home_view_model.dart';
import '../procedure/procedure_args.dart';
import '../procedure/procedure_screen.dart';
import 'calendar_view_model.dart';
import 'widgets/day_cell.dart';

// === Calendar Screen ===
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // === Lifecycle ===
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CalendarViewModel>().loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalendarViewModel>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(
          l10n.calendar,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: context.colors.background,
        elevation: 0,
        centerTitle: true,
      ),
      body: _buildBody(viewModel, l10n),
    );
  }

  // === Body ===
  Widget _buildBody(CalendarViewModel viewModel, AppLocalizations l10n) {
    if (viewModel.isLoading && !viewModel.hasLoadedOnce) {
      return const ShimmerCard(height: 400);
    }

    if (viewModel.routineData == null) {
      return EmptyState(
        icon: Icons.calendar_month_rounded,
        title: l10n.noRoutineYet,
        subtitle: l10n.noRoutineYetDesc,
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.sm),
          _buildCalendar(viewModel),
          const SizedBox(height: AppSpacing.lg),
          _buildSelectedDayCard(viewModel, l10n),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  // === Calendar Widget ===
  Widget _buildCalendar(CalendarViewModel viewModel) {
    return TableCalendar(
      firstDay: DateTime.utc(2024, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: viewModel.focusedDay,
      selectedDayPredicate: (day) => isSameDay(viewModel.selectedDay, day),
      calendarFormat: CalendarFormat.month,
      availableCalendarFormats: const {CalendarFormat.month: 'Month'},
      startingDayOfWeek: StartingDayOfWeek.monday,
      rowHeight: 56,
      onDaySelected: (selectedDay, focusedDay) {
        viewModel.selectDay(selectedDay);
      },
      onPageChanged: (focusedDay) {
        viewModel.updateFocusedDay(focusedDay);
      },
      // === Header Style ===
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        leftChevronIcon: const Icon(
          Icons.chevron_left_rounded,
          color: AppColors.primary,
        ),
        rightChevronIcon: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.primary,
        ),
        titleTextStyle: TextStyle(
          color: context.colors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      // === Days of Week Style ===
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: TextStyle(
          color: context.colors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        weekendStyle: TextStyle(
          color: context.colors.textTertiary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      // === Calendar Style ===
      calendarStyle: const CalendarStyle(
        outsideDaysVisible: true,
        cellMargin: EdgeInsets.zero,
        cellPadding: EdgeInsets.zero,
      ),
      // === Custom Builders ===
      calendarBuilders: CalendarBuilders(
        defaultBuilder: (context, day, focusedDay) => _buildDayCell(
          viewModel,
          day,
          isToday: false,
          isSelected: false,
          isOutside: false,
        ),
        todayBuilder: (context, day, focusedDay) => _buildDayCell(
          viewModel,
          day,
          isToday: true,
          isSelected: isSameDay(viewModel.selectedDay, day),
          isOutside: false,
        ),
        selectedBuilder: (context, day, focusedDay) => _buildDayCell(
          viewModel,
          day,
          isToday: isSameDay(day, DateTime.now()),
          isSelected: true,
          isOutside: false,
        ),
        outsideBuilder: (context, day, focusedDay) => _buildDayCell(
          viewModel,
          day,
          isToday: false,
          isSelected: false,
          isOutside: true,
        ),
      ),
    );
  }

  // === Day Cell Builder ===
  Widget _buildDayCell(
    CalendarViewModel viewModel,
    DateTime day, {
    required bool isToday,
    required bool isSelected,
    required bool isOutside,
  }) {
    final treatment = viewModel.getTreatmentForDay(day);
    final isCompleted = viewModel.isDayCompleted(day);

    return DayCell(
      day: day,
      isToday: isToday,
      isSelected: isSelected,
      isOutside: isOutside,
      treatment: treatment,
      isCompleted: isCompleted,
    );
  }

  // === Selected Day Card ===
  Widget _buildSelectedDayCard(CalendarViewModel viewModel, AppLocalizations l10n) {
    final dayModel = viewModel.selectedDayTreatment;

    if (dayModel == null) {
      if (viewModel.selectedDay != null) {
        return _buildRestDayCard(l10n);
      }
      return const SizedBox.shrink();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Container(
        key: ValueKey(dayModel.date),
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: dayModel.treatment.color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Header Row ===
            Row(
              children: [
                Icon(
                  dayModel.treatment.icon,
                  color: dayModel.treatment.color,
                  size: 24,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    dayModel.treatment.localizedName(context),
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (viewModel.isDayCompleted(dayModel.date))
                  _buildDoneChip(viewModel, dayModel.date, l10n),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            // === Treatment Badge ===
            TreatmentBadge(treatment: dayModel.treatment, isCompact: true),
            const SizedBox(height: AppSpacing.md),
            // === Action Buttons (stacked vertically) ===
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () =>
                    _openProcedure(dayModel.date, dayModel.treatment),
                icon: Icon(
                  viewModel.isDayCompleted(dayModel.date)
                      ? Icons.replay_rounded
                      : Icons.play_arrow_rounded,
                  size: 22,
                ),
                label: Text(
                  viewModel.isDayCompleted(dayModel.date)
                      ? l10n.retakeProcedure
                      : l10n.startProcedure,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: dayModel.treatment.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            if (!viewModel.isDayCompleted(dayModel.date)) ...[
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _moveProcedure(viewModel, dayModel.date),
                  icon: const Icon(Icons.event_repeat_rounded, size: 18),
                  label: Text(l10n.rescheduleProcedure),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.colors.textPrimary,
                    side: BorderSide(color: context.colors.surfaceLight),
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
            ],
          ],
        ),
      ),
    );
  }

  // === Done Chip (tap to unmark) ===
  Widget _buildDoneChip(
    CalendarViewModel viewModel,
    DateTime date,
    AppLocalizations l10n,
  ) {
    return InkWell(
      onTap: () async {
        await viewModel.unmarkDayCompleted(date);
        if (mounted) {
          try {
            await context.read<HomeViewModel>().loadData();
          } catch (_) {}
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Tooltip(
        message: l10n.unmarkTooltip,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.success.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                l10n.done,
                style: const TextStyle(
                  color: AppColors.success,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.close_rounded,
                color: AppColors.success,
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === Move Procedure (date picker) ===
  Future<void> _moveProcedure(
    CalendarViewModel viewModel,
    DateTime currentDate,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: l10n.moveProcedureDesc,
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.primary,
            surface: context.colors.surface,
            onSurface: context.colors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      await viewModel.moveProcedure(currentDate, picked);
    }
  }

  // === Rest Day Card ===
  Widget _buildRestDayCard(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.bedtime_rounded,
            color: context.colors.textSecondary,
            size: 24,
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            l10n.restDay,
            style: TextStyle(
              color: context.colors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // === Navigation ===
  void _openProcedure(DateTime date, TreatmentType treatment) {
    final tutorialService = context.read<TutorialDataService>();
    final localeCode = Localizations.localeOf(context).languageCode;
    final tutorial =
        tutorialService.getTutorialForTreatment(treatment, localeCode);
    if (tutorial == null) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProcedureScreen(
          args: ProcedureArgs(tutorial: tutorial, date: date),
        ),
      ),
    );
  }
}
