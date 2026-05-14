// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cronograma Capilar';

  @override
  String get onboardingTitle1 => 'Tu cabello merece un plan';

  @override
  String get onboardingDesc1 =>
      'Una rutina personalizada basada en tu tipo de cabello';

  @override
  String get onboardingTitle2 => 'Quiz rápido, rutina a medida';

  @override
  String get onboardingDesc2 =>
      'Responde algunas preguntas y obtén tu cronograma ideal';

  @override
  String get onboardingTitle3 => 'Tutoriales paso a paso';

  @override
  String get onboardingDesc3 =>
      'Aprende las mejores técnicas para cada tratamiento';

  @override
  String get skip => 'Saltar';

  @override
  String get getStarted => 'Empezar';

  @override
  String get next => 'Siguiente';

  @override
  String get home => 'Inicio';

  @override
  String get calendar => 'Calendario';

  @override
  String get tutorials => 'Tutoriales';

  @override
  String get profile => 'Perfil';

  @override
  String get settings => 'Ajustes';

  @override
  String get todayRoutine => 'Rutina de Hoy';

  @override
  String get noRoutineToday => '¡Día de descanso! Tu cabello te lo agradece.';

  @override
  String get weeklyProgress => 'Progreso Semanal';

  @override
  String completedOf(int completed, int total) {
    return '$completed de $total';
  }

  @override
  String get hydration => 'Hidratación';

  @override
  String get nutrition => 'Nutrición';

  @override
  String get reconstruction => 'Reconstrucción';

  @override
  String get restDay => 'Día de descanso';

  @override
  String get markComplete => 'Marcar como Hecho';

  @override
  String get completed => '¡Completado!';

  @override
  String get done => 'Hecho';

  @override
  String get quizTitle => 'Conozcamos tu cabello';

  @override
  String get quizHairType => '¿Cuál es tu tipo de cabello?';

  @override
  String get straight => 'Liso';

  @override
  String get wavy => 'Ondulado';

  @override
  String get curly => 'Rizado';

  @override
  String get coily => 'Afro';

  @override
  String get quizOiliness => '¿Cómo está la oleosidad de tu cuero cabelludo?';

  @override
  String get oily => 'Graso';

  @override
  String get normal => 'Normal';

  @override
  String get dry => 'Seco';

  @override
  String get quizDamage => '¿Tu cabello está dañado?';

  @override
  String get noDamage => 'No';

  @override
  String get lightDamage => 'Un poco';

  @override
  String get heavyDamage => 'Muy dañado';

  @override
  String get quizChemical => '¿Usas tratamientos químicos?';

  @override
  String get noChemical => 'No';

  @override
  String get lightChemical => 'Leve (tinte)';

  @override
  String get heavyChemical => 'Fuerte (decoloración, alisado)';

  @override
  String get quizGoal => '¿Cuál es tu objetivo principal?';

  @override
  String get goalHydrate => 'Hidratar';

  @override
  String get goalNourish => 'Nutrir';

  @override
  String get goalReconstruct => 'Reparar daños';

  @override
  String get goalAntiFrizz => 'Reducir frizz';

  @override
  String get goalGrowth => 'Crecimiento';

  @override
  String get quizWashFrequency => '¿Cuántas veces lavas tu cabello por semana?';

  @override
  String timesPerWeek(int count) {
    return '${count}x por semana';
  }

  @override
  String get quizHeatUsage => '¿Usas herramientas de calor?';

  @override
  String get heatNever => 'Nunca';

  @override
  String get heatSometimes => 'A veces';

  @override
  String get heatAlways => 'Siempre';

  @override
  String get generateRoutine => 'Generar Mi Cronograma';

  @override
  String get routineReady => '¡Tu cronograma está listo!';

  @override
  String get routineReadyDesc =>
      'Aquí está tu cronograma capilar personalizado';

  @override
  String get startRoutine => 'Iniciar Cronograma';

  @override
  String get viewTutorial => 'Ver Tutorial';

  @override
  String get steps => 'Pasos';

  @override
  String get stepByStep => 'Paso a paso';

  @override
  String get duration => 'Duración';

  @override
  String minutes(int min) {
    return '$min min';
  }

  @override
  String get tips => 'Consejos';

  @override
  String get products => 'Productos';

  @override
  String get tutorialHydration => 'Tratamiento de Hidratación';

  @override
  String get tutorialNutrition => 'Tratamiento de Nutrición';

  @override
  String get tutorialReconstruction => 'Tratamiento de Reconstrucción';

  @override
  String get tutorialWashing => 'Lavado del Cabello';

  @override
  String get tutorialScalp => 'Tratamiento del Cuero Cabelludo';

  @override
  String get tutorialTrimming => 'Corte y Mantenimiento';

  @override
  String get retakeQuiz => 'Rehacer Quiz';

  @override
  String get hairProfile => 'Perfil Capilar';

  @override
  String get myHairProfile => 'Mi Perfil Capilar';

  @override
  String get language => 'Idioma';

  @override
  String get appearance => 'Apariencia';

  @override
  String get darkMode => 'Modo Oscuro';

  @override
  String get lightMode => 'Modo Claro';

  @override
  String get systemMode => 'Sistema';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get rateApp => 'Calificar App';

  @override
  String get shareApp => 'Compartir App';

  @override
  String get feedback => 'Comentarios';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get termsOfService => 'Términos de Servicio';

  @override
  String version(String version) {
    return 'Versión $version';
  }

  @override
  String get upcomingTreatments => 'Próximos';

  @override
  String step(int number) {
    return 'Paso $number';
  }

  @override
  String get procedure => 'Procedimiento';

  @override
  String get startProcedure => 'Iniciar procedimiento';

  @override
  String get retakeProcedure => 'Rehacer procedimiento';

  @override
  String get finishProcedure => 'Finalizar procedimiento';

  @override
  String get procedureCompleted => 'Procedimiento completado';

  @override
  String get markAllSteps => 'Marca todos los pasos';

  @override
  String get noRoutineYet => 'Sin cronograma aún';

  @override
  String get noRoutineYetDesc =>
      'Completa el quiz para generar tu cronograma personalizado.';

  @override
  String get noTutorialsAvailable => 'No hay tutoriales disponibles';

  @override
  String get shareAppMessage =>
      'Conoce Cronograma Capilar — ¡tu rutina capilar personalizada!';

  @override
  String get chooseSchedule => 'Elige tu cronograma';

  @override
  String get chooseScheduleDesc =>
      'Selecciona la distribución de días que mejor se ajuste a tu semana';

  @override
  String option(int number) {
    return 'Opción $number';
  }

  @override
  String get selectThis => 'Elegir este';

  @override
  String get rescheduleProcedure => 'Reprogramar';

  @override
  String get moveProcedure => 'Mover procedimiento';

  @override
  String get moveProcedureDesc =>
      'Elige una nueva fecha para este procedimiento';

  @override
  String get missedProceduresTitle => 'Te perdiste algunos procedimientos';

  @override
  String get missedProceduresDesc => '¿Deseas reprogramarlos?';

  @override
  String get reschedule => 'Reprogramar';

  @override
  String missedSingleTitle(int count) {
    return '$count procedimiento perdido';
  }

  @override
  String missedPluralTitle(int count) {
    return '$count procedimientos perdidos';
  }

  @override
  String get rescheduleAll => 'Reprogramar para los próximos días disponibles';

  @override
  String get skipAll => 'Dejar así';

  @override
  String get monday => 'Lun';

  @override
  String get tuesday => 'Mar';

  @override
  String get wednesday => 'Mié';

  @override
  String get thursday => 'Jue';

  @override
  String get friday => 'Vie';

  @override
  String get saturday => 'Sáb';

  @override
  String get sunday => 'Dom';

  @override
  String get unmarkDone => 'Desmarcar como hecho';

  @override
  String get unmarkTooltip => 'Desmarcar';
}
