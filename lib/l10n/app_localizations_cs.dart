// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Šachové království';

  @override
  String get mapTitle => 'Království';

  @override
  String get comingSoon => 'Brzy';

  @override
  String get locked => 'Zamčeno';

  @override
  String get start => 'Hrát!';

  @override
  String get again => 'Znovu';

  @override
  String get next => 'Dál';

  @override
  String get back => 'Zpět';

  @override
  String get yes => 'Ano';

  @override
  String get no => 'Ne';

  @override
  String get wellDone => 'Výborně!';

  @override
  String get lessonDone => 'Lekce hotová!';

  @override
  String get taskWon => 'Hurá!';

  @override
  String get tryAgain => 'Zkusíme to znovu!';

  @override
  String get botWon => 'Robůtek vyhrál. Hrajeme znovu!';

  @override
  String get promoted => 'Proměna v královnu!';

  @override
  String get lavaWarning => 'Au, láva!';

  @override
  String tapTarget(String target) {
    return 'Klepni na: $target';
  }

  @override
  String street(String name) {
    return 'ulici $name';
  }

  @override
  String house(String name) {
    return 'řadu $name';
  }

  @override
  String room(String name) {
    return 'komnatu $name';
  }

  @override
  String get dragHint => 'Přetáhni figurku na šachovnici';

  @override
  String get armies => 'Armády';

  @override
  String get myArmy => 'Moje armáda';

  @override
  String get rivalArmy => 'Soupeř';

  @override
  String get battleDemo => 'Zkušební bitva';

  @override
  String taskOf(int n, int total) {
    return 'Úkol $n z $total';
  }

  @override
  String get opponentThinking => 'Robůtek přemýšlí…';

  @override
  String get hallTitle => 'Síň slávy';

  @override
  String get hallGolden => 'Zlatá šachovnice';

  @override
  String get hallGoldenHint => '64 nejslavnějších partií';

  @override
  String get hallMatches => 'Zápasy o korunu';

  @override
  String get hallMatchesHint => 'Všechny zápasy o titul mistra světa';

  @override
  String get hallWomen => 'Šampionky';

  @override
  String get hallWomenHint => 'Mistryně světa a jejich partie';

  @override
  String get hallChallenge => 'Mistr a vyzyvatel';

  @override
  String hallChallengeHint(String year) {
    return 'Nejkrásnější výhry obou hráčů zápasu o titul $year';
  }

  @override
  String hallStickers(int n, int total) {
    return '$n z $total';
  }

  @override
  String get hallFideLine => 'Titul FIDE 1993–2006';

  @override
  String get hallTiebreak => 'Rychlá partie';

  @override
  String get replayCheck => 'Šach!';

  @override
  String get replayMate => 'Mat!';

  @override
  String get replayCastle => 'Král se schoval do hradu!';

  @override
  String get replaySacrifice => 'Odvážná oběť!';

  @override
  String get replayEndMate => 'Mat! Bitva je vyhraná.';

  @override
  String get replayEndResign => 'Král se uklonil a podal korunu. Konec bitvy!';

  @override
  String get replayEndDraw => 'Remíza! Oba králové si podali ruce.';

  @override
  String get replayEndUnfinished => 'Tahle bitva se ještě hraje.';

  @override
  String get replayPlay => 'Přehrát';

  @override
  String get replayPause => 'Pauza';

  @override
  String get replayNextBattle => 'Další bitva';

  @override
  String get replayChronicle => 'Kronika';

  @override
  String get replayStepBack => 'Tah zpět';

  @override
  String get replayStepForward => 'Tah vpřed';

  @override
  String replayMoveOf(int n, int total) {
    return 'Tah $n z $total';
  }

  @override
  String get liveTitle => 'Právě se hraje';

  @override
  String get liveSwitch => 'Partie z internetu';

  @override
  String get liveSwitchHint =>
      'Živé turnaje se stahují jen se zapnutým přepínačem.';

  @override
  String get liveNothing => 'Teď se nic nehraje.';

  @override
  String get liveError => 'Nepodařilo se načíst. Zkus to později.';

  @override
  String get liveOffline => 'Bez internetu: ukazuji, co je už stažené.';

  @override
  String liveGame(int n) {
    return 'Partie $n';
  }

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get settingsBattles => 'Bitvy při braní';

  @override
  String get settingsBattlesHint =>
      'Vypnuté: sebraná figurka jen zmizí v obláčku.';

  @override
  String get settingsClassic => 'Klasické šachové figurky';

  @override
  String get settingsClassicHint => 'V partiích místo postav armád.';

  @override
  String get settingsRate => 'Ohodnotit appku';

  @override
  String get settingsStats => 'Anonymní statistiky';

  @override
  String get settingsStatsHint =>
      'Které lekce a obrazovky se používají, nic, co by vás identifikovalo. Pomáhá zlepšit appku.';

  @override
  String get parentGateTitle => 'Pro rodiče';

  @override
  String parentGateAsk(int a, int b) {
    return 'Kolik je $a × $b?';
  }

  @override
  String get liveBadge => 'Živě';

  @override
  String get liveSkip => 'Přeskočit';

  @override
  String get liveTryOwn => 'Zkusím to sám';

  @override
  String get liveAdviser => 'Rádce';

  @override
  String get liveBackToGame => 'Zpět k partii';

  @override
  String get liveNewMove => 'Nový tah!';

  @override
  String liveNewMoves(int n) {
    return 'Nové tahy: $n';
  }

  @override
  String get liveTimeTrouble => 'Dochází čas!';

  @override
  String get liveAdviserThinking => 'Rádce ještě přemýšlí.';

  @override
  String get liveAdviserContinue => 'Zkusím pokračovat sám';

  @override
  String get liveAhead => 'Kdo vede';

  @override
  String get liveClockApprox => 'Čas je přibližný';

  @override
  String get liveReset => 'Od začátku';

  @override
  String liveStartsAt(String time) {
    return 'Začátek v $time';
  }

  @override
  String liveDepth(int n) {
    return 'hloubka $n';
  }
}
