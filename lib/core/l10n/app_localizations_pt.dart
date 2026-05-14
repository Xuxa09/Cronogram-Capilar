// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Cronograma Capilar';

  @override
  String get onboardingTitle1 => 'Seu cabelo merece um plano';

  @override
  String get onboardingDesc1 =>
      'Uma rotina personalizada baseada no seu tipo de cabelo';

  @override
  String get onboardingTitle2 => 'Quiz rápido, rotina sob medida';

  @override
  String get onboardingDesc2 =>
      'Responda algumas perguntas e receba seu cronograma ideal';

  @override
  String get onboardingTitle3 => 'Tutoriais passo a passo';

  @override
  String get onboardingDesc3 =>
      'Aprenda as melhores técnicas para cada tratamento';

  @override
  String get skip => 'Pular';

  @override
  String get getStarted => 'Começar';

  @override
  String get next => 'Próximo';

  @override
  String get home => 'Início';

  @override
  String get calendar => 'Calendário';

  @override
  String get tutorials => 'Tutoriais';

  @override
  String get profile => 'Perfil';

  @override
  String get settings => 'Ajustes';

  @override
  String get todayRoutine => 'Rotina de Hoje';

  @override
  String get noRoutineToday => 'Dia de descanso! Seu cabelo agradece.';

  @override
  String get weeklyProgress => 'Progresso Semanal';

  @override
  String completedOf(int completed, int total) {
    return '$completed de $total';
  }

  @override
  String get hydration => 'Hidratação';

  @override
  String get nutrition => 'Nutrição';

  @override
  String get reconstruction => 'Reconstrução';

  @override
  String get restDay => 'Dia de descanso';

  @override
  String get markComplete => 'Marcar como Feito';

  @override
  String get completed => 'Concluído!';

  @override
  String get done => 'Concluído';

  @override
  String get quizTitle => 'Vamos conhecer seu cabelo';

  @override
  String get quizHairType => 'Qual é o seu tipo de cabelo?';

  @override
  String get straight => 'Liso';

  @override
  String get wavy => 'Ondulado';

  @override
  String get curly => 'Cacheado';

  @override
  String get coily => 'Crespo';

  @override
  String get quizOiliness => 'Como está a oleosidade do couro cabeludo?';

  @override
  String get oily => 'Oleoso';

  @override
  String get normal => 'Normal';

  @override
  String get dry => 'Seco';

  @override
  String get quizDamage => 'Seu cabelo está danificado?';

  @override
  String get noDamage => 'Não';

  @override
  String get lightDamage => 'Um pouco';

  @override
  String get heavyDamage => 'Muito danificado';

  @override
  String get quizChemical => 'Usa química no cabelo?';

  @override
  String get noChemical => 'Não';

  @override
  String get lightChemical => 'Leve (tintura)';

  @override
  String get heavyChemical => 'Pesada (descoloração, progressiva)';

  @override
  String get quizGoal => 'Qual seu principal objetivo?';

  @override
  String get goalHydrate => 'Hidratar';

  @override
  String get goalNourish => 'Nutrir';

  @override
  String get goalReconstruct => 'Reparar danos';

  @override
  String get goalAntiFrizz => 'Reduzir frizz';

  @override
  String get goalGrowth => 'Crescimento';

  @override
  String get quizWashFrequency => 'Quantas vezes lava o cabelo por semana?';

  @override
  String timesPerWeek(int count) {
    return '${count}x por semana';
  }

  @override
  String get quizHeatUsage => 'Usa ferramentas de calor?';

  @override
  String get heatNever => 'Nunca';

  @override
  String get heatSometimes => 'Às vezes';

  @override
  String get heatAlways => 'Sempre';

  @override
  String get generateRoutine => 'Gerar Meu Cronograma';

  @override
  String get routineReady => 'Seu cronograma está pronto!';

  @override
  String get routineReadyDesc =>
      'Aqui está seu cronograma capilar personalizado';

  @override
  String get startRoutine => 'Iniciar Cronograma';

  @override
  String get viewTutorial => 'Ver Tutorial';

  @override
  String get steps => 'Passos';

  @override
  String get stepByStep => 'Passo a passo';

  @override
  String get duration => 'Duração';

  @override
  String minutes(int min) {
    return '$min min';
  }

  @override
  String get tips => 'Dicas';

  @override
  String get products => 'Produtos';

  @override
  String get tutorialHydration => 'Tratamento de Hidratação';

  @override
  String get tutorialNutrition => 'Tratamento de Nutrição';

  @override
  String get tutorialReconstruction => 'Tratamento de Reconstrução';

  @override
  String get tutorialWashing => 'Lavagem do Cabelo';

  @override
  String get tutorialScalp => 'Tratamento do Couro Cabeludo';

  @override
  String get tutorialTrimming => 'Corte e Manutenção';

  @override
  String get retakeQuiz => 'Refazer Quiz';

  @override
  String get hairProfile => 'Perfil Capilar';

  @override
  String get myHairProfile => 'Meu Perfil Capilar';

  @override
  String get language => 'Idioma';

  @override
  String get appearance => 'Aparência';

  @override
  String get darkMode => 'Modo Escuro';

  @override
  String get lightMode => 'Modo Claro';

  @override
  String get systemMode => 'Sistema';

  @override
  String get notifications => 'Notificações';

  @override
  String get rateApp => 'Avaliar App';

  @override
  String get shareApp => 'Compartilhar App';

  @override
  String get feedback => 'Feedback';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get termsOfService => 'Termos de Uso';

  @override
  String version(String version) {
    return 'Versão $version';
  }

  @override
  String get upcomingTreatments => 'Próximos';

  @override
  String step(int number) {
    return 'Passo $number';
  }

  @override
  String get procedure => 'Procedimento';

  @override
  String get startProcedure => 'Iniciar procedimento';

  @override
  String get retakeProcedure => 'Refazer procedimento';

  @override
  String get finishProcedure => 'Concluir procedimento';

  @override
  String get procedureCompleted => 'Procedimento concluído';

  @override
  String get markAllSteps => 'Marque todos os passos';

  @override
  String get noRoutineYet => 'Sem cronograma ainda';

  @override
  String get noRoutineYetDesc =>
      'Complete o quiz para gerar seu cronograma personalizado.';

  @override
  String get noTutorialsAvailable => 'Nenhum tutorial disponível';

  @override
  String get shareAppMessage =>
      'Conheça o Cronograma Capilar — sua rotina capilar personalizada!';

  @override
  String get chooseSchedule => 'Escolha seu cronograma';

  @override
  String get chooseScheduleDesc =>
      'Selecione a distribuição de dias que melhor encaixa na sua semana';

  @override
  String option(int number) {
    return 'Opção $number';
  }

  @override
  String get selectThis => 'Escolher este';

  @override
  String get rescheduleProcedure => 'Remarcar';

  @override
  String get moveProcedure => 'Mover procedimento';

  @override
  String get moveProcedureDesc =>
      'Escolha uma nova data para este procedimento';

  @override
  String get missedProceduresTitle => 'Você perdeu alguns procedimentos';

  @override
  String get missedProceduresDesc => 'Deseja remarcá-los?';

  @override
  String get reschedule => 'Remarcar';

  @override
  String missedSingleTitle(int count) {
    return '$count procedimento perdido';
  }

  @override
  String missedPluralTitle(int count) {
    return '$count procedimentos perdidos';
  }

  @override
  String get rescheduleAll => 'Remarcar para os próximos dias disponíveis';

  @override
  String get skipAll => 'Manter sem alterar';

  @override
  String get monday => 'Seg';

  @override
  String get tuesday => 'Ter';

  @override
  String get wednesday => 'Qua';

  @override
  String get thursday => 'Qui';

  @override
  String get friday => 'Sex';

  @override
  String get saturday => 'Sáb';

  @override
  String get sunday => 'Dom';

  @override
  String get unmarkDone => 'Desmarcar como feito';

  @override
  String get unmarkTooltip => 'Desmarcar';
}
