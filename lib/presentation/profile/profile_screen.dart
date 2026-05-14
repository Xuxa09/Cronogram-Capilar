import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/hair_profile_model.dart';
import '../../data/services/storage_service.dart';
import '../common/widgets/pressable_scale.dart';
import '../../core/l10n/app_localizations.dart';
import '../hair_tests/hair_tests_screen.dart';
import 'package:provider/provider.dart';

// === Profile Screen ===
class ProfileScreen extends StatelessWidget {
  final VoidCallback onRetakeQuiz;
  final VoidCallback onOpenSettings;

  const ProfileScreen({
    super.key,
    required this.onRetakeQuiz,
    required this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final storage = context.read<StorageService>();
    final profile = storage.getHairProfile();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.profile),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: onOpenSettings,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: AppSpacing.lg),
            if (profile != null) ...[
              Text(l10n.hairProfile,
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.md),
              _buildProfileCard(context, profile, l10n),
              const SizedBox(height: AppSpacing.lg),
              _buildHairTestsButton(context),
            ],
            const SizedBox(height: AppSpacing.lg),
            _buildRetakeQuizButton(context, l10n),
          ],
        ),
      ),
    );
  }

  // === Widgets ===
  Widget _buildProfileHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.face_rounded,
              size: 40,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.myHairProfile,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    HairProfileModel profile,
    AppLocalizations l10n,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _profileRow(context, Icons.texture_rounded,
              l10n.quizHairType, _hairTypeName(profile.hairType, l10n)),
          _divider(context),
          _profileRow(context, Icons.opacity_rounded,
              l10n.quizOiliness, _oilinessName(profile.oiliness, l10n)),
          _divider(context),
          _profileRow(context, Icons.warning_amber_rounded,
              l10n.quizDamage, _damageName(profile.damageLevel, l10n)),
          _divider(context),
          _profileRow(context, Icons.science_rounded,
              l10n.quizChemical, _chemicalName(profile.chemicalLevel, l10n)),
          _divider(context),
          _profileRow(context, Icons.flag_rounded,
              l10n.quizGoal, _goalName(profile.goal, l10n)),
          _divider(context),
          _profileRow(context, Icons.calendar_today_rounded,
              l10n.quizWashFrequency, l10n.timesPerWeek(profile.washFrequency)),
          _divider(context),
          _profileRow(context, Icons.whatshot_rounded,
              l10n.quizHeatUsage, _heatName(profile.heatUsage, l10n)),
        ],
      ),
    );
  }

  Widget _profileRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    return Divider(
      color: Theme.of(context).brightness == Brightness.dark
          ? context.colors.surfaceLight
          : AppColors.surfaceLightSecondary,
      height: 1,
    );
  }

  Widget _buildHairTestsButton(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final title = switch (code) {
      'pt' => 'Fazer testes capilares',
      'es' => 'Hacer tests capilares',
      _ => 'Take hair tests',
    };
    final subtitle = switch (code) {
      'pt' => 'Refine seu perfil com testes simples em casa',
      'es' => 'Refina tu perfil con tests sencillos en casa',
      _ => 'Refine your profile with simple at-home tests',
    };

    return PressableScale(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const HairTestsScreen()),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.science_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: context.colors.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Icon(Icons.chevron_right_rounded,
                color: context.colors.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _buildRetakeQuizButton(BuildContext context, AppLocalizations l10n) {
    return PressableScale(
      onPressed: onRetakeQuiz,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.refresh_rounded, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Text(
              l10n.retakeQuiz,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // === Helpers ===
  String _hairTypeName(HairType type, AppLocalizations l10n) {
    switch (type) {
      case HairType.straight: return l10n.straight;
      case HairType.wavy: return l10n.wavy;
      case HairType.curly: return l10n.curly;
      case HairType.coily: return l10n.coily;
    }
  }

  String _oilinessName(Oiliness o, AppLocalizations l10n) {
    switch (o) {
      case Oiliness.oily: return l10n.oily;
      case Oiliness.normal: return l10n.normal;
      case Oiliness.dry: return l10n.dry;
    }
  }

  String _damageName(DamageLevel d, AppLocalizations l10n) {
    switch (d) {
      case DamageLevel.none: return l10n.noDamage;
      case DamageLevel.light: return l10n.lightDamage;
      case DamageLevel.heavy: return l10n.heavyDamage;
    }
  }

  String _chemicalName(ChemicalLevel c, AppLocalizations l10n) {
    switch (c) {
      case ChemicalLevel.none: return l10n.noChemical;
      case ChemicalLevel.light: return l10n.lightChemical;
      case ChemicalLevel.heavy: return l10n.heavyChemical;
    }
  }

  String _goalName(HairGoal g, AppLocalizations l10n) {
    switch (g) {
      case HairGoal.hydrate: return l10n.goalHydrate;
      case HairGoal.nourish: return l10n.goalNourish;
      case HairGoal.reconstruct: return l10n.goalReconstruct;
      case HairGoal.antiFrizz: return l10n.goalAntiFrizz;
      case HairGoal.growth: return l10n.goalGrowth;
    }
  }

  String _heatName(HeatUsage h, AppLocalizations l10n) {
    switch (h) {
      case HeatUsage.never: return l10n.heatNever;
      case HeatUsage.sometimes: return l10n.heatSometimes;
      case HeatUsage.always: return l10n.heatAlways;
    }
  }
}
