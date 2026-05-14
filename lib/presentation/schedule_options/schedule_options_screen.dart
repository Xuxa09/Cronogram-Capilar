import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/haptic_service.dart';
import '../../data/models/hair_profile_model.dart';
import '../../data/services/routine_generator_service.dart';
import '../common/widgets/pressable_scale.dart';

// === Schedule Options Screen ===
class ScheduleOptionsScreen extends StatefulWidget {
  final HairProfileModel profile;
  final RoutineGeneratorService generator;
  final void Function(List<int> washDays) onSelected;

  const ScheduleOptionsScreen({
    super.key,
    required this.profile,
    required this.generator,
    required this.onSelected,
  });

  @override
  State<ScheduleOptionsScreen> createState() => _ScheduleOptionsScreenState();
}

class _ScheduleOptionsScreenState extends State<ScheduleOptionsScreen> {
  // === Properties ===
  int _selectedIndex = 0;

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final patterns = widget.generator.getPatternOptions(widget.profile.washFrequency);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        backgroundColor: context.colors.background,
        foregroundColor: context.colors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.md),
              _buildHeader(l10n),
              const SizedBox(height: AppSpacing.xl),
              Expanded(
                child: ListView.builder(
                  itemCount: patterns.length,
                  itemBuilder: (context, index) {
                    final pattern = patterns[index];
                    final isSelected = _selectedIndex == index;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: _buildPatternCard(
                        pattern: pattern,
                        index: index,
                        isSelected: isSelected,
                        l10n: l10n,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _buildContinueButton(l10n, patterns),
            ],
          ),
        ),
      ),
    );
  }

  // === Widgets: Header ===
  Widget _buildHeader(AppLocalizations l10n) {
    return Column(
      children: [
        const Icon(
          Icons.calendar_view_week_rounded,
          size: 48,
          color: AppColors.primary,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.chooseSchedule,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.chooseScheduleDesc,
          style: TextStyle(
            color: context.colors.textSecondary,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // === Widgets: Pattern Card ===
  Widget _buildPatternCard({
    required SchedulePattern pattern,
    required int index,
    required bool isSelected,
    required AppLocalizations l10n,
  }) {
    final weekdays = [
      l10n.monday,
      l10n.tuesday,
      l10n.wednesday,
      l10n.thursday,
      l10n.friday,
      l10n.saturday,
      l10n.sunday,
    ];

    return PressableScale(
      onPressed: () {
        HapticService.selection();
        setState(() => _selectedIndex = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 2,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    l10n.option(index + 1),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (dayIndex) {
                final isWashDay = pattern.washDays.contains(dayIndex);
                return Column(
                  children: [
                    Text(
                      weekdays[dayIndex],
                      style: TextStyle(
                        color: context.colors.textTertiary,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isWashDay
                            ? AppColors.primary.withValues(alpha: 0.85)
                            : context.colors.surfaceLight,
                        shape: BoxShape.circle,
                      ),
                      child: isWashDay
                          ? const Icon(
                              Icons.water_drop_rounded,
                              color: Colors.white,
                              size: 16,
                            )
                          : null,
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // === Widgets: Continue Button ===
  Widget _buildContinueButton(
    AppLocalizations l10n,
    List<SchedulePattern> patterns,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          HapticService.success();
          widget.onSelected(patterns[_selectedIndex].washDays);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: Text(l10n.selectThis),
      ),
    );
  }
}
