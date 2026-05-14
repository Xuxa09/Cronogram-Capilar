import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/haptic_service.dart';
import '../../data/models/hair_profile_model.dart';
import '../../data/models/hair_test_model.dart';
import '../../data/services/routine_generator_service.dart';
import '../../data/services/storage_service.dart';
import '../calendar/calendar_view_model.dart';
import '../home/home_view_model.dart';

// === Hair Test Detail Screen ===
// 3 stages: instructions → pick a result → confirm & apply to profile.
// When [quizMode] is true, the final action pops the screen with the
// [HairTestResultValue] instead of updating the (not-yet-existing) profile.
class HairTestDetailScreen extends StatefulWidget {
  final HairTestModel test;
  final bool quizMode;

  const HairTestDetailScreen({
    super.key,
    required this.test,
    this.quizMode = false,
  });

  @override
  State<HairTestDetailScreen> createState() => _HairTestDetailScreenState();
}

enum _Stage { instructions, pickResult, summary }

class _HairTestDetailScreenState extends State<HairTestDetailScreen> {
  _Stage _stage = _Stage.instructions;
  HairTestResult? _selectedResult;

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(
          widget.test.title,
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
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: _buildStage(context, code),
                ),
              ),
            ),
            _buildBottomBar(context, code),
          ],
        ),
      ),
    );
  }

  // === Stage Router ===
  Widget _buildStage(BuildContext context, String code) {
    switch (_stage) {
      case _Stage.instructions:
        return _buildInstructions(context, code);
      case _Stage.pickResult:
        return _buildPickResult(context, code);
      case _Stage.summary:
        return _buildSummary(context, code);
    }
  }

  // === Stage 1: Instructions ===
  Widget _buildInstructions(BuildContext context, String code) {
    final test = widget.test;
    return Column(
      key: const ValueKey('instructions'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        // === Header card ===
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  test.iconEmoji,
                  style: const TextStyle(fontSize: 38),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                test.shortDescription,
                style: TextStyle(
                  color: context.colors.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs + 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.timer_outlined,
                        size: 16, color: AppColors.primary),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      '${test.durationMinutes} min',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // === Materials ===
        _sectionLabel(context, _pick(code, 'WHAT YOU NEED',
            'O QUE VOCÊ PRECISA', 'LO QUE NECESITAS')),
        const SizedBox(height: AppSpacing.sm),
        ...test.materials.map((m) => _bullet(context, m)),
        const SizedBox(height: AppSpacing.xl),
        // === Steps ===
        _sectionLabel(context, _pick(code, 'STEP BY STEP',
            'PASSO A PASSO', 'PASO A PASO')),
        const SizedBox(height: AppSpacing.sm),
        ...test.steps.asMap().entries.map(
              (e) => _numberedStep(context, e.key + 1, e.value),
            ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }

  // === Stage 2: Pick Result ===
  Widget _buildPickResult(BuildContext context, String code) {
    final test = widget.test;
    return Column(
      key: const ValueKey('pickResult'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        Text(
          test.resultPrompt,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          _pick(code, 'Pick the option that best describes what you observed.',
              'Selecione a opção que melhor descreve o que você viu.',
              'Selecciona la opción que mejor describe lo que viste.'),
          style: TextStyle(
            color: context.colors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ...test.results.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: _resultOption(context, r),
            )),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }

  Widget _resultOption(BuildContext context, HairTestResult result) {
    final isSelected = _selectedResult?.id == result.id;
    return GestureDetector(
      onTap: () {
        HapticService.selection();
        setState(() => _selectedResult = result);
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.6)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              alignment: Alignment.center,
              child: isSelected
                  ? const Icon(Icons.check_rounded,
                      color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                result.title,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // === Stage 3: Summary + Confirm ===
  Widget _buildSummary(BuildContext context, String code) {
    final result = _selectedResult!;
    return Column(
      key: const ValueKey('summary'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        // === Result header ===
        Container(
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
                  const Icon(Icons.insights_rounded,
                      color: AppColors.primary, size: 22),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    _pick(code, 'YOUR RESULT', 'SEU RESULTADO',
                        'TU RESULTADO'),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                result.title,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        // === Description ===
        _sectionLabel(context, _pick(code, 'WHAT THIS MEANS',
            'O QUE ISSO SIGNIFICA', 'QUÉ SIGNIFICA ESTO')),
        const SizedBox(height: AppSpacing.sm),
        Text(
          result.description,
          style: TextStyle(
            color: context.colors.textSecondary,
            fontSize: 15,
            height: 1.55,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        // === Recommendation ===
        _sectionLabel(context, _pick(code, 'OUR RECOMMENDATION',
            'NOSSA RECOMENDAÇÃO', 'NUESTRA RECOMENDACIÓN')),
        const SizedBox(height: AppSpacing.sm),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            result.recommendation,
            style: TextStyle(
              color: context.colors.textPrimary,
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        // === Profile change preview (skipped in quiz mode — no profile yet) ===
        if (!widget.quizMode) _buildChangePreview(context, code),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildChangePreview(BuildContext context, String code) {
    final storage = context.read<StorageService>();
    final profile = storage.getHairProfile();
    if (profile == null) return const SizedBox.shrink();

    final changes = _describeChanges(profile, _selectedResult!.value, code);
    if (changes.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded,
                  size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                _pick(code, 'WHAT WILL CHANGE',
                    'O QUE VAI MUDAR', 'QUÉ CAMBIARÁ'),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ...changes.map(
            (c) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                '• $c',
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // === Bottom Bar ===
  Widget _buildBottomBar(BuildContext context, String code) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.md,
        AppSpacing.screenPadding,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: context.colors.background,
        border: Border(
          top: BorderSide(color: context.colors.surfaceLight, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          if (_stage != _Stage.instructions) ...[
            Expanded(
              child: SizedBox(
                height: 52,
                child: OutlinedButton(
                  onPressed: _onBack,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.colors.textPrimary,
                    side: BorderSide(color: context.colors.surfaceLight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    _pick(code, 'Back', 'Voltar', 'Volver'),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isPrimaryEnabled() ? _onPrimary : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: context.colors.surfaceLight,
                  disabledForegroundColor: context.colors.textTertiary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  _primaryLabel(code),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // === Stage Actions ===
  bool _isPrimaryEnabled() {
    switch (_stage) {
      case _Stage.instructions:
        return true;
      case _Stage.pickResult:
        return _selectedResult != null;
      case _Stage.summary:
        return true;
    }
  }

  String _primaryLabel(String code) {
    switch (_stage) {
      case _Stage.instructions:
        return _pick(code, "I've done it", 'Já fiz', 'Ya lo hice');
      case _Stage.pickResult:
        return _pick(code, 'Continue', 'Continuar', 'Continuar');
      case _Stage.summary:
        return widget.quizMode
            ? _pick(code, 'Use this result',
                'Usar este resultado', 'Usar este resultado')
            : _pick(code, 'Update my profile',
                'Atualizar meu perfil', 'Actualizar mi perfil');
    }
  }

  void _onBack() {
    HapticService.selection();
    setState(() {
      if (_stage == _Stage.pickResult) {
        _stage = _Stage.instructions;
      } else if (_stage == _Stage.summary) {
        _stage = _Stage.pickResult;
      }
    });
  }

  Future<void> _onPrimary() async {
    HapticService.selection();
    switch (_stage) {
      case _Stage.instructions:
        setState(() => _stage = _Stage.pickResult);
        return;
      case _Stage.pickResult:
        setState(() => _stage = _Stage.summary);
        return;
      case _Stage.summary:
        await _applyResult();
        return;
    }
  }

  Future<void> _applyResult() async {
    final result = _selectedResult!;

    // === Quiz mode: just return the value to the caller ===
    if (widget.quizMode) {
      HapticService.success();
      Navigator.of(context).pop(result.value);
      return;
    }

    final storage = context.read<StorageService>();
    final generator = context.read<RoutineGeneratorService>();
    final profile = storage.getHairProfile();
    if (profile == null) return;

    final updated = profile.copyWith(
      porosity: result.value.porosity,
      elasticity: result.value.elasticity,
      oiliness: result.value.oiliness,
      damageLevel: result.value.damageLevel,
    );

    await storage.saveHairProfile(updated);

    // === Regenerate routine — generator picks default pattern from washFrequency ===
    final newRoutine = generator.generate(updated);
    await storage.saveRoutineData(newRoutine);

    HapticService.success();

    if (!mounted) return;

    // === Refresh dependent view models ===
    try {
      await context.read<HomeViewModel>().loadData();
    } catch (_) {}
    if (!mounted) return;
    try {
      await context.read<CalendarViewModel>().loadData();
    } catch (_) {}

    if (!mounted) return;
    final code = Localizations.localeOf(context).languageCode;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _pick(code, 'Profile updated successfully',
              'Perfil atualizado com sucesso',
              'Perfil actualizado correctamente'),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop(true);
  }

  // === Reusable Pieces ===
  Widget _sectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _bullet(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm + 2),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 14,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberedStep(BuildContext context, int n, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$n',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                text,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 14,
                  height: 1.55,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // === Changes preview ===
  List<String> _describeChanges(
    HairProfileModel current,
    HairTestResultValue value,
    String code,
  ) {
    final out = <String>[];
    if (value.porosity != null && value.porosity != current.porosity) {
      out.add(_pick(code,
          'Porosity → ${_porosityName(value.porosity!, code)}',
          'Porosidade → ${_porosityName(value.porosity!, code)}',
          'Porosidad → ${_porosityName(value.porosity!, code)}'));
    }
    if (value.elasticity != null && value.elasticity != current.elasticity) {
      out.add(_pick(code,
          'Elasticity → ${_elasticityName(value.elasticity!, code)}',
          'Elasticidade → ${_elasticityName(value.elasticity!, code)}',
          'Elasticidad → ${_elasticityName(value.elasticity!, code)}'));
    }
    if (value.oiliness != null && value.oiliness != current.oiliness) {
      out.add(_pick(code,
          'Oiliness → ${_oilinessName(value.oiliness!, code)}',
          'Oleosidade → ${_oilinessName(value.oiliness!, code)}',
          'Grasa → ${_oilinessName(value.oiliness!, code)}'));
    }
    if (value.damageLevel != null &&
        value.damageLevel != current.damageLevel) {
      out.add(_pick(code,
          'Damage level → ${_damageName(value.damageLevel!, code)}',
          'Nível de dano → ${_damageName(value.damageLevel!, code)}',
          'Nivel de daño → ${_damageName(value.damageLevel!, code)}'));
    }
    if (out.isEmpty) {
      out.add(_pick(code,
          'Your profile is already aligned with this result.',
          'Seu perfil já está alinhado com esse resultado.',
          'Tu perfil ya está alineado con este resultado.'));
    } else {
      out.add(_pick(code,
          'Your routine will be regenerated automatically.',
          'Sua rotina será regenerada automaticamente.',
          'Tu rutina será regenerada automáticamente.'));
    }
    return out;
  }

  String _porosityName(Porosity p, String code) => switch (p) {
        Porosity.low => _pick(code, 'Low', 'Baixa', 'Baja'),
        Porosity.medium => _pick(code, 'Medium', 'Média', 'Media'),
        Porosity.high => _pick(code, 'High', 'Alta', 'Alta'),
      };

  String _elasticityName(Elasticity e, String code) => switch (e) {
        Elasticity.good => _pick(code, 'Good', 'Boa', 'Buena'),
        Elasticity.low => _pick(code, 'Low', 'Baixa', 'Baja'),
        Elasticity.fragile =>
          _pick(code, 'Fragile', 'Frágil', 'Frágil'),
      };

  String _oilinessName(Oiliness o, String code) => switch (o) {
        Oiliness.oily => _pick(code, 'Oily', 'Oleoso', 'Graso'),
        Oiliness.normal => _pick(code, 'Normal', 'Normal', 'Normal'),
        Oiliness.dry => _pick(code, 'Dry', 'Seco', 'Seco'),
      };

  String _damageName(DamageLevel d, String code) => switch (d) {
        DamageLevel.none =>
          _pick(code, 'None', 'Nenhum', 'Ninguno'),
        DamageLevel.light =>
          _pick(code, 'Light', 'Leve', 'Leve'),
        DamageLevel.heavy =>
          _pick(code, 'Heavy', 'Intenso', 'Intenso'),
      };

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
