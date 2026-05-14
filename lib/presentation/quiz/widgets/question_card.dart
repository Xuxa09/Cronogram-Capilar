import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../common/widgets/pressable_scale.dart';

// === Option Data ===
class QuestionOption {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const QuestionOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });
}

// === Helper Test Chip Data (shown below the options) ===
class HelperTestChip {
  final String label;
  final String emoji;
  final VoidCallback onTap;

  const HelperTestChip({
    required this.label,
    required this.emoji,
    required this.onTap,
  });
}

// === Question Card Widget ===
class QuestionCard extends StatelessWidget {
  final String title;
  final List<QuestionOption> options;
  final int crossAxisCount;
  final List<HelperTestChip> helperTests;
  final String? helperTestsLabel;

  const QuestionCard({
    super.key,
    required this.title,
    required this.options,
    this.crossAxisCount = 2,
    this.helperTests = const [],
    this.helperTestsLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === Title ===
          const SizedBox(height: AppSpacing.xxl),
          Text(
            title,
            style: TextStyle(
              color: context.colors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // === Options Grid ===
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                childAspectRatio: crossAxisCount == 2 ? 1.1 : 2.8,
              ),
              itemCount: options.length,
              itemBuilder: (context, index) {
                return _OptionTile(option: options[index]);
              },
            ),
          ),

          // === Helper Tests ===
          if (helperTests.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            if (helperTestsLabel != null) ...[
              Text(
                helperTestsLabel!,
                style: TextStyle(
                  color: context.colors.textTertiary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: helperTests.map(_HelperChip.new).toList(),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

// === Helper Test Chip ===
class _HelperChip extends StatelessWidget {
  final HelperTestChip chip;
  const _HelperChip(this.chip);

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onPressed: chip.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(chip.emoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: AppSpacing.xs + 2),
            Text(
              chip.label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 14,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

// === Option Tile ===
class _OptionTile extends StatelessWidget {
  final QuestionOption option;

  const _OptionTile({required this.option});

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onPressed: option.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: option.isSelected
              ? AppColors.primary.withValues(alpha: 0.15)
              : context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: option.isSelected
                ? AppColors.primary
                : context.colors.surface,
            width: 2,
          ),
          boxShadow: option.isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // === Icon ===
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: option.isSelected
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : context.colors.surfaceLight,
                shape: BoxShape.circle,
              ),
              child: Icon(
                option.icon,
                color: option.isSelected
                    ? AppColors.primary
                    : context.colors.textSecondary,
                size: 28,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // === Label ===
            Text(
              option.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: option.isSelected
                    ? AppColors.primary
                    : context.colors.textPrimary,
                fontSize: 14,
                fontWeight: option.isSelected
                    ? FontWeight.w600
                    : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
