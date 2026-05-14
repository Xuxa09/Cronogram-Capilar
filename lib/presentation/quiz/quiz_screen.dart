import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/haptic_service.dart';
import '../../data/models/hair_profile_model.dart';
import '../../data/models/hair_test_model.dart';
import '../../data/services/hair_test_data_service.dart';
import '../common/widgets/pressable_scale.dart';
import '../hair_tests/hair_test_detail_screen.dart';
import 'quiz_view_model.dart';
import 'widgets/question_card.dart';

// === Quiz Screen ===
class QuizScreen extends StatelessWidget {
  final void Function(HairProfileModel profile) onComplete;

  const QuizScreen({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuizViewModel(),
      child: _QuizBody(onComplete: onComplete),
    );
  }
}

// === Quiz Body ===
class _QuizBody extends StatelessWidget {
  final void Function(HairProfileModel profile) onComplete;

  const _QuizBody({required this.onComplete});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuizViewModel>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            // === Progress Bar ===
            _ProgressHeader(
              progress: vm.progress,
              onBack: vm.currentPage > 0 ? vm.previousPage : null,
            ),

            // === Page View ===
            Expanded(
              child: PageView(
                controller: vm.pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: vm.onPageChanged,
                children: [
                  _buildHairTypePage(vm, l10n),
                  _buildOilinessPage(context, vm, l10n),
                  _buildDamagePage(context, vm, l10n),
                  _buildChemicalPage(vm, l10n),
                  _buildGoalPage(vm, l10n),
                  _buildWashFrequencyPage(vm, l10n),
                  _buildHeatUsagePage(vm, l10n),
                ],
              ),
            ),

            // === Generate Button (last page only) ===
            if (vm.isLastPage && vm.canBuildProfile)
              _GenerateButton(
                label: l10n.generateRoutine,
                onPressed: () {
                  HapticService.success();
                  onComplete(vm.buildProfile());
                },
              ),
          ],
        ),
      ),
    );
  }

  // === Page Builders ===
  Widget _buildHairTypePage(QuizViewModel vm, AppLocalizations l10n) {
    return QuestionCard(
      title: l10n.quizHairType,
      options: [
        QuestionOption(
          label: l10n.straight,
          icon: Icons.texture_rounded,
          isSelected: vm.hairType == HairType.straight,
          onTap: () => vm.setHairType(HairType.straight),
        ),
        QuestionOption(
          label: l10n.wavy,
          icon: Icons.waves_rounded,
          isSelected: vm.hairType == HairType.wavy,
          onTap: () => vm.setHairType(HairType.wavy),
        ),
        QuestionOption(
          label: l10n.curly,
          icon: Icons.cyclone_rounded,
          isSelected: vm.hairType == HairType.curly,
          onTap: () => vm.setHairType(HairType.curly),
        ),
        QuestionOption(
          label: l10n.coily,
          icon: Icons.blur_circular_rounded,
          isSelected: vm.hairType == HairType.coily,
          onTap: () => vm.setHairType(HairType.coily),
        ),
      ],
    );
  }

  Widget _buildOilinessPage(
    BuildContext context,
    QuizViewModel vm,
    AppLocalizations l10n,
  ) {
    return QuestionCard(
      title: l10n.quizOiliness,
      crossAxisCount: 1,
      options: [
        QuestionOption(
          label: l10n.oily,
          icon: Icons.water_drop_rounded,
          isSelected: vm.oiliness == Oiliness.oily,
          onTap: () => vm.setOiliness(Oiliness.oily),
        ),
        QuestionOption(
          label: l10n.normal,
          icon: Icons.balance_rounded,
          isSelected: vm.oiliness == Oiliness.normal,
          onTap: () => vm.setOiliness(Oiliness.normal),
        ),
        QuestionOption(
          label: l10n.dry,
          icon: Icons.grain_rounded,
          isSelected: vm.oiliness == Oiliness.dry,
          onTap: () => vm.setOiliness(Oiliness.dry),
        ),
      ],
      helperTestsLabel: _pickHelperLabel(context),
      helperTests: _testsByField(context, HairTestField.oiliness, (value) {
        if (value.oiliness != null) vm.setOiliness(value.oiliness!);
      }),
    );
  }

  Widget _buildDamagePage(
    BuildContext context,
    QuizViewModel vm,
    AppLocalizations l10n,
  ) {
    return QuestionCard(
      title: l10n.quizDamage,
      crossAxisCount: 1,
      options: [
        QuestionOption(
          label: l10n.noDamage,
          icon: Icons.check_circle_outline_rounded,
          isSelected: vm.damageLevel == DamageLevel.none,
          onTap: () => vm.setDamageLevel(DamageLevel.none),
        ),
        QuestionOption(
          label: l10n.lightDamage,
          icon: Icons.warning_amber_rounded,
          isSelected: vm.damageLevel == DamageLevel.light,
          onTap: () => vm.setDamageLevel(DamageLevel.light),
        ),
        QuestionOption(
          label: l10n.heavyDamage,
          icon: Icons.error_outline_rounded,
          isSelected: vm.damageLevel == DamageLevel.heavy,
          onTap: () => vm.setDamageLevel(DamageLevel.heavy),
        ),
      ],
      helperTestsLabel: _pickHelperLabel(context),
      helperTests: [
        ..._testsByField(context, HairTestField.elasticity, (value) {
          if (value.damageLevel != null) vm.setDamageLevel(value.damageLevel!);
        }),
        ..._testsByField(context, HairTestField.hydrationNeed, (value) {
          if (value.damageLevel != null) vm.setDamageLevel(value.damageLevel!);
        }),
      ],
    );
  }

  // === Helper Tests Builder ===
  String _pickHelperLabel(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    switch (code) {
      case 'pt':
        return 'NÃO SABE? FAÇA UM TESTE';
      case 'es':
        return '¿NO SABES? HAZ UN TEST';
      default:
        return "NOT SURE? TAKE A TEST";
    }
  }

  List<HelperTestChip> _testsByField(
    BuildContext context,
    HairTestField field,
    void Function(HairTestResultValue value) onResult,
  ) {
    final code = Localizations.localeOf(context).languageCode;
    final service = context.read<HairTestDataService>();
    return service
        .getAllTests(code)
        .where((t) => t.field == field)
        .map(
          (test) => HelperTestChip(
            label: test.title,
            emoji: test.iconEmoji,
            onTap: () async {
              final result = await Navigator.of(context).push<HairTestResultValue>(
                MaterialPageRoute(
                  builder: (_) =>
                      HairTestDetailScreen(test: test, quizMode: true),
                ),
              );
              if (result != null) onResult(result);
            },
          ),
        )
        .toList();
  }

  Widget _buildChemicalPage(QuizViewModel vm, AppLocalizations l10n) {
    return QuestionCard(
      title: l10n.quizChemical,
      crossAxisCount: 1,
      options: [
        QuestionOption(
          label: l10n.noChemical,
          icon: Icons.check_circle_outline_rounded,
          isSelected: vm.chemicalLevel == ChemicalLevel.none,
          onTap: () => vm.setChemicalLevel(ChemicalLevel.none),
        ),
        QuestionOption(
          label: l10n.lightChemical,
          icon: Icons.colorize_rounded,
          isSelected: vm.chemicalLevel == ChemicalLevel.light,
          onTap: () => vm.setChemicalLevel(ChemicalLevel.light),
        ),
        QuestionOption(
          label: l10n.heavyChemical,
          icon: Icons.science_rounded,
          isSelected: vm.chemicalLevel == ChemicalLevel.heavy,
          onTap: () => vm.setChemicalLevel(ChemicalLevel.heavy),
        ),
      ],
    );
  }

  Widget _buildGoalPage(QuizViewModel vm, AppLocalizations l10n) {
    return QuestionCard(
      title: l10n.quizGoal,
      options: [
        QuestionOption(
          label: l10n.goalHydrate,
          icon: Icons.opacity_rounded,
          isSelected: vm.goal == HairGoal.hydrate,
          onTap: () => vm.setGoal(HairGoal.hydrate),
        ),
        QuestionOption(
          label: l10n.goalNourish,
          icon: Icons.spa_rounded,
          isSelected: vm.goal == HairGoal.nourish,
          onTap: () => vm.setGoal(HairGoal.nourish),
        ),
        QuestionOption(
          label: l10n.goalReconstruct,
          icon: Icons.build_rounded,
          isSelected: vm.goal == HairGoal.reconstruct,
          onTap: () => vm.setGoal(HairGoal.reconstruct),
        ),
        QuestionOption(
          label: l10n.goalAntiFrizz,
          icon: Icons.air_rounded,
          isSelected: vm.goal == HairGoal.antiFrizz,
          onTap: () => vm.setGoal(HairGoal.antiFrizz),
        ),
        QuestionOption(
          label: l10n.goalGrowth,
          icon: Icons.trending_up_rounded,
          isSelected: vm.goal == HairGoal.growth,
          onTap: () => vm.setGoal(HairGoal.growth),
        ),
      ],
    );
  }

  Widget _buildWashFrequencyPage(QuizViewModel vm, AppLocalizations l10n) {
    return QuestionCard(
      title: l10n.quizWashFrequency,
      options: [
        for (int i = 1; i <= 4; i++)
          QuestionOption(
            label: i == 4
                ? '4+ ${l10n.timesPerWeek(4).split(' ').skip(1).join(' ')}'
                : l10n.timesPerWeek(i),
            icon: Icons.calendar_today_rounded,
            isSelected: vm.washFrequency == i,
            onTap: () {
              vm.setWashFrequency(i);
              if (!vm.isLastPage) {
                Future.delayed(const Duration(milliseconds: 350), () {
                  vm.nextPage();
                });
              }
            },
          ),
      ],
    );
  }

  Widget _buildHeatUsagePage(QuizViewModel vm, AppLocalizations l10n) {
    return QuestionCard(
      title: l10n.quizHeatUsage,
      crossAxisCount: 1,
      options: [
        QuestionOption(
          label: l10n.heatNever,
          icon: Icons.do_not_disturb_rounded,
          isSelected: vm.heatUsage == HeatUsage.never,
          onTap: () => vm.setHeatUsage(HeatUsage.never),
        ),
        QuestionOption(
          label: l10n.heatSometimes,
          icon: Icons.whatshot_outlined,
          isSelected: vm.heatUsage == HeatUsage.sometimes,
          onTap: () => vm.setHeatUsage(HeatUsage.sometimes),
        ),
        QuestionOption(
          label: l10n.heatAlways,
          icon: Icons.whatshot_rounded,
          isSelected: vm.heatUsage == HeatUsage.always,
          onTap: () => vm.setHeatUsage(HeatUsage.always),
        ),
      ],
    );
  }
}

// === Progress Header ===
class _ProgressHeader extends StatelessWidget {
  final double progress;
  final VoidCallback? onBack;

  const _ProgressHeader({required this.progress, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          // === Back Button ===
          AnimatedOpacity(
            opacity: onBack != null ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: IconButton(
              onPressed: onBack,
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: context.colors.textSecondary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),

          // === Progress Bar ===
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: context.colors.surface,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                  minHeight: 6,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xxl),
        ],
      ),
    );
  }
}

// === Generate Button ===
class _GenerateButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _GenerateButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.sm,
        AppSpacing.screenPadding,
        AppSpacing.lg,
      ),
      child: PressableScale(
        onPressed: onPressed,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
