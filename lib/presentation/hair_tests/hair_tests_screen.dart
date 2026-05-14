import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/hair_test_model.dart';
import '../../data/services/hair_test_data_service.dart';
import '../common/widgets/pressable_scale.dart';
import 'hair_test_detail_screen.dart';

// === Hair Tests Screen ===
class HairTestsScreen extends StatelessWidget {
  const HairTestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final code = Localizations.localeOf(context).languageCode;
    final tests = context.read<HairTestDataService>().getAllTests(code);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(
          _pick(code, 'Hair Tests', 'Testes Capilares', 'Tests Capilares'),
          style: TextStyle(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: context.colors.background,
        foregroundColor: context.colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.sm),
              _buildIntro(context, code),
              const SizedBox(height: AppSpacing.lg),
              ...tests.map((test) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: _buildTestCard(context, test, l10n),
                  )),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  // === Intro Banner ===
  Widget _buildIntro(BuildContext context, String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.science_outlined,
                  size: 22, color: AppColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                _pick(code, 'Know your hair better',
                    'Conheça melhor seu cabelo',
                    'Conoce mejor tu cabello'),
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            _pick(code,
                'These tests help refine your hair profile. Results can update your routine automatically.',
                'Esses testes ajudam a refinar seu perfil capilar. Os resultados podem atualizar sua rotina automaticamente.',
                'Estos tests ayudan a refinar tu perfil capilar. Los resultados pueden actualizar tu rutina automáticamente.'),
            style: TextStyle(
              color: context.colors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // === Test Card ===
  Widget _buildTestCard(
    BuildContext context,
    HairTestModel test,
    AppLocalizations l10n,
  ) {
    return PressableScale(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => HairTestDetailScreen(test: test),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            // === Emoji avatar ===
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(
                test.iconEmoji,
                style: const TextStyle(fontSize: 28),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            // === Content ===
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    test.title,
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    test.shortDescription,
                    style: TextStyle(
                      color: context.colors.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined,
                          size: 14, color: context.colors.textTertiary),
                      const SizedBox(width: 4),
                      Text(
                        '${test.durationMinutes} min',
                        style: TextStyle(
                          color: context.colors.textTertiary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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

  // === Pick by locale ===
  String _pick(String code, String en, String pt, String es) {
    switch (code) {
      case 'pt':
        return pt;
      case 'es':
        return es;
      default:
        return en;
    }
  }
}
