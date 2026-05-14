import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/haptic_service.dart';
import '../../data/models/routine_day_model.dart';
import '../../data/models/tutorial_model.dart';
import '../calendar/calendar_view_model.dart';
import '../home/home_view_model.dart';
import 'procedure_args.dart';

// === Procedure Screen ===
class ProcedureScreen extends StatefulWidget {
  final ProcedureArgs args;

  const ProcedureScreen({super.key, required this.args});

  @override
  State<ProcedureScreen> createState() => _ProcedureScreenState();
}

class _ProcedureScreenState extends State<ProcedureScreen> {
  // === Properties ===
  late final Set<int> _checkedSteps;
  bool _alreadyCompleted = false;

  // === Lifecycle ===
  @override
  void initState() {
    super.initState();
    _checkedSteps = <int>{};
    _alreadyCompleted =
        context.read<CalendarViewModel>().isDayCompleted(widget.args.date);
  }

  // === Helpers ===
  TutorialModel get _tutorial => widget.args.tutorial;

  Color get _accentColor {
    switch (_tutorial.treatmentType) {
      case TreatmentType.hydration:
        return AppColors.hydration;
      case TreatmentType.nutrition:
        return AppColors.nutrition;
      case TreatmentType.reconstruction:
        return AppColors.reconstruction;
      case null:
        return AppColors.primary;
    }
  }

  bool get _allStepsChecked =>
      _checkedSteps.length == _tutorial.steps.length;

  void _toggleStep(int order) {
    HapticService.selection();
    setState(() {
      if (_checkedSteps.contains(order)) {
        _checkedSteps.remove(order);
      } else {
        _checkedSteps.add(order);
      }
    });
  }

  Future<void> _markAsDone() async {
    HapticService.success();
    await context.read<CalendarViewModel>().markDayCompleted(widget.args.date);
    if (mounted) {
      // === Refresh home if available ===
      try {
        await context.read<HomeViewModel>().loadData();
      } catch (_) {}
    }
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(
          l10n.procedure,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.md),
                    _buildHeader(),
                    const SizedBox(height: AppSpacing.xl),
                    _buildAboutSection(context),
                    const SizedBox(height: AppSpacing.xl),
                    _buildStepsSection(l10n),
                    const SizedBox(height: AppSpacing.xl),
                    if (_tutorial.tipKeys.isNotEmpty) ...[
                      _buildTipsSection(l10n),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ],
                ),
              ),
            ),
            _buildBottomBar(l10n),
          ],
        ),
      ),
    );
  }

  // === Widgets: Header ===
  Widget _buildHeader() {
    return Container(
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
              color: _accentColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: Text(
              _tutorial.iconEmoji,
              style: const TextStyle(fontSize: 38),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            _tutorial.titleKey,
            style: TextStyle(
              color: context.colors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs + 2,
            ),
            decoration: BoxDecoration(
              color: _accentColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.timer_outlined, size: 16, color: _accentColor),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${_tutorial.totalDurationMinutes} min',
                  style: TextStyle(
                    color: _accentColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // === Widgets: About ===
  Widget _buildAboutSection(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final info = _aboutInfo(code);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // === Section Title ===
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 20, color: _accentColor),
              const SizedBox(width: AppSpacing.sm),
              Text(
                info.sectionTitle,
                style: TextStyle(
                  color: context.colors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          // === Purpose ===
          Text(
            info.purposeLabel,
            style: TextStyle(
              color: _accentColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            info.purpose,
            style: TextStyle(
              color: context.colors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // === Signs ===
          Text(
            info.signsLabel,
            style: TextStyle(
              color: _accentColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...info.signs.map(
            (sign) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm + 2),
                  Expanded(
                    child: Text(
                      sign,
                      style: TextStyle(
                        color: context.colors.textSecondary,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          // === Frequency ===
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: _accentColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.event_repeat_rounded, size: 18, color: _accentColor),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.frequencyLabel,
                        style: TextStyle(
                          color: _accentColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        info.frequency,
                        style: TextStyle(
                          color: context.colors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // === About Info per Treatment ===
  _AboutInfo _aboutInfo(String code) {
    String pick(String en, String pt, String es) {
      switch (code) {
        case 'pt':
          return pt;
        case 'es':
          return es;
        default:
          return en;
      }
    }

    final sectionTitle = pick(
      'About this procedure',
      'Sobre este procedimento',
      'Sobre este procedimiento',
    );
    final purposeLabel = pick('PURPOSE', 'PARA QUE SERVE', 'PARA QUÉ SIRVE');
    final signsLabel = pick(
      'SIGNS YOUR HAIR NEEDS IT',
      'SINAIS QUE SEU CABELO PRECISA',
      'SEÑALES DE QUE TU CABELLO LO NECESITA',
    );
    final frequencyLabel = pick(
      'RECOMMENDED FREQUENCY',
      'FREQUÊNCIA RECOMENDADA',
      'FRECUENCIA RECOMENDADA',
    );

    switch (_tutorial.treatmentType) {
      case TreatmentType.hydration:
        return _AboutInfo(
          sectionTitle: sectionTitle,
          purposeLabel: purposeLabel,
          signsLabel: signsLabel,
          frequencyLabel: frequencyLabel,
          purpose: pick(
            'Hydration replenishes the water in your hair fibers, restoring softness, elasticity and shine. It is the foundation of every hair routine and balances out nutrition and reconstruction treatments.',
            'A hidratação repõe a água dos fios, devolvendo maciez, elasticidade e brilho. É a base de qualquer cronograma capilar e equilibra os tratamentos de nutrição e reconstrução.',
            'La hidratación repone el agua de las fibras, devolviendo suavidad, elasticidad y brillo. Es la base de cualquier rutina capilar y equilibra los tratamientos de nutrición y reconstrucción.',
          ),
          signs: [
            pick(
              'Dry, rough or dull hair',
              'Cabelo seco, áspero ou sem brilho',
              'Cabello seco, áspero o sin brillo',
            ),
            pick(
              'Hair feels stiff and lacks movement',
              'Fios duros e sem movimento',
              'Cabello duro y sin movimiento',
            ),
            pick(
              'Frizz and lack of definition',
              'Frizz e falta de definição',
              'Frizz y falta de definición',
            ),
            pick(
              'Hair quickly tangles after washing',
              'Cabelo embaraça rápido após a lavagem',
              'El cabello se enreda rápido después del lavado',
            ),
          ],
          frequency: pick(
            '2 to 3 times per week — most frequent treatment in the schedule',
            '2 a 3 vezes por semana — tratamento mais frequente do cronograma',
            '2 a 3 veces por semana — el tratamiento más frecuente',
          ),
        );

      case TreatmentType.nutrition:
        return _AboutInfo(
          sectionTitle: sectionTitle,
          purposeLabel: purposeLabel,
          signsLabel: signsLabel,
          frequencyLabel: frequencyLabel,
          purpose: pick(
            'Nutrition replaces the natural lipids and oils that the hair loses with washes, dyes and heat. It seals the cuticle, controls frizz and brings back softness and shine.',
            'A nutrição repõe os lipídios e óleos naturais que o cabelo perde com lavagens, química e calor. Sela a cutícula, controla o frizz e devolve maciez e brilho.',
            'La nutrición repone los lípidos y aceites naturales que el cabello pierde con lavados, químicos y calor. Sella la cutícula, controla el frizz y devuelve suavidad y brillo.',
          ),
          signs: [
            pick(
              'Constant frizz, even after hydration',
              'Frizz constante, mesmo após a hidratação',
              'Frizz constante, incluso después de hidratar',
            ),
            pick(
              'Dry, opaque hair without shine',
              'Cabelo ressecado e opaco, sem brilho',
              'Cabello reseco y opaco, sin brillo',
            ),
            pick(
              'Hair feels rough and porous to the touch',
              'Fios ásperos e porosos ao toque',
              'Cabello áspero y poroso al tacto',
            ),
            pick(
              'Damaged ends with frequent breakage',
              'Pontas castigadas com quebra frequente',
              'Puntas castigadas con quiebre frecuente',
            ),
          ],
          frequency: pick(
            '1 to 2 times per week, depending on dryness level',
            '1 a 2 vezes por semana, dependendo do nível de ressecamento',
            '1 a 2 veces por semana, según el nivel de sequedad',
          ),
        );

      case TreatmentType.reconstruction:
        return _AboutInfo(
          sectionTitle: sectionTitle,
          purposeLabel: purposeLabel,
          signsLabel: signsLabel,
          frequencyLabel: frequencyLabel,
          purpose: pick(
            'Reconstruction restores the proteins (keratin, collagen, amino acids) that form the hair structure. It rebuilds strength in chemically treated, brittle or very damaged hair.',
            'A reconstrução repõe as proteínas (queratina, colágeno, aminoácidos) que formam a estrutura do fio. Devolve resistência a cabelos com química, fragilizados ou muito danificados.',
            'La reconstrucción repone las proteínas (queratina, colágeno, aminoácidos) que forman la estructura del cabello. Devuelve resistencia a cabellos con químicos, frágiles o muy dañados.',
          ),
          signs: [
            pick(
              'Hair stretches a lot when wet (high elasticity)',
              'Cabelo estica muito quando molhado (elasticidade alta)',
              'El cabello se estira mucho mojado (alta elasticidad)',
            ),
            pick(
              'Excessive breakage when combing',
              'Quebra excessiva ao pentear',
              'Quiebre excesivo al peinar',
            ),
            pick(
              'Hair feels mushy or "chewing-gum" wet',
              'Fio mole, com sensação de "chiclete" molhado',
              'Cabello blando, con sensación de "chicle" mojado',
            ),
            pick(
              'Recently bleached, dyed, straightened or relaxed hair',
              'Cabelo descolorido, tingido, alisado ou relaxado recentemente',
              'Cabello decolorado, teñido, alisado o relajado recientemente',
            ),
          ],
          frequency: pick(
            'Every 10 to 15 days — always followed by hydration on the next wash',
            'A cada 10 a 15 dias — sempre seguida de hidratação na próxima lavagem',
            'Cada 10 a 15 días — siempre seguida de hidratación en el siguiente lavado',
          ),
        );

      case null:
        return _AboutInfo(
          sectionTitle: sectionTitle,
          purposeLabel: purposeLabel,
          signsLabel: signsLabel,
          frequencyLabel: frequencyLabel,
          purpose: _tutorial.descriptionKey,
          signs: const [],
          frequency: '',
        );
    }
  }

  // === Widgets: Steps ===
  Widget _buildStepsSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              l10n.stepByStep,
              style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Text(
              '${_checkedSteps.length}/${_tutorial.steps.length}',
              style: TextStyle(
                color: _accentColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        ..._tutorial.steps.map(_buildStepItem),
      ],
    );
  }

  Widget _buildStepItem(TutorialStep step) {
    final checked = _checkedSteps.contains(step.order);
    return GestureDetector(
      onTap: () => _toggleStep(step.order),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: checked
                ? _accentColor.withValues(alpha: 0.5)
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Checkbox-style number ===
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: checked ? _accentColor : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: _accentColor, width: 2),
              ),
              alignment: Alignment.center,
              child: checked
                  ? const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 18,
                    )
                  : Text(
                      '${step.order}',
                      style: TextStyle(
                        color: _accentColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    step.titleKey,
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration:
                          checked ? TextDecoration.lineThrough : null,
                      decorationColor: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    step.descriptionKey,
                    style: TextStyle(
                      color: context.colors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  if (step.durationMinutes != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm + 2,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.surfaceLight,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: 14,
                            color: context.colors.textTertiary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            '${step.durationMinutes} min',
                            style: TextStyle(
                              color: context.colors.textTertiary,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // === Widgets: Tips ===
  Widget _buildTipsSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.tips,
          style: TextStyle(
            color: context.colors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: _tutorial.tipKeys.map((tip) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('💡', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: AppSpacing.sm + 2),
                    Expanded(
                      child: Text(
                        tip,
                        style: TextStyle(
                          color: context.colors.textSecondary,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // === Widgets: Bottom Bar ===
  Widget _buildBottomBar(AppLocalizations l10n) {
    final isDone = _alreadyCompleted;
    final canFinish = _allStepsChecked && !isDone;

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
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton.icon(
          onPressed: isDone ? null : (canFinish ? _markAsDone : null),
          icon: Icon(
            isDone ? Icons.check_circle_rounded : Icons.task_alt_rounded,
            size: 22,
          ),
          label: Text(
            isDone
                ? l10n.procedureCompleted
                : canFinish
                    ? l10n.finishProcedure
                    : l10n.markAllSteps,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: isDone ? AppColors.success : _accentColor,
            foregroundColor: Colors.white,
            disabledBackgroundColor: context.colors.surfaceLight,
            disabledForegroundColor: context.colors.textTertiary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }
}

// === About Info ===
class _AboutInfo {
  final String sectionTitle;
  final String purposeLabel;
  final String signsLabel;
  final String frequencyLabel;
  final String purpose;
  final List<String> signs;
  final String frequency;

  const _AboutInfo({
    required this.sectionTitle,
    required this.purposeLabel,
    required this.signsLabel,
    required this.frequencyLabel,
    required this.purpose,
    required this.signs,
    required this.frequency,
  });
}
