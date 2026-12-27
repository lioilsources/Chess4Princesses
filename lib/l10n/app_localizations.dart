import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('or'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In cs, this message translates to:
  /// **'Šachové království'**
  String get appTitle;

  /// No description provided for @mapTitle.
  ///
  /// In cs, this message translates to:
  /// **'Království'**
  String get mapTitle;

  /// No description provided for @comingSoon.
  ///
  /// In cs, this message translates to:
  /// **'Brzy'**
  String get comingSoon;

  /// No description provided for @locked.
  ///
  /// In cs, this message translates to:
  /// **'Zamčeno'**
  String get locked;

  /// No description provided for @start.
  ///
  /// In cs, this message translates to:
  /// **'Hrát!'**
  String get start;

  /// No description provided for @again.
  ///
  /// In cs, this message translates to:
  /// **'Znovu'**
  String get again;

  /// No description provided for @next.
  ///
  /// In cs, this message translates to:
  /// **'Dál'**
  String get next;

  /// No description provided for @back.
  ///
  /// In cs, this message translates to:
  /// **'Zpět'**
  String get back;

  /// No description provided for @yes.
  ///
  /// In cs, this message translates to:
  /// **'Ano'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In cs, this message translates to:
  /// **'Ne'**
  String get no;

  /// No description provided for @wellDone.
  ///
  /// In cs, this message translates to:
  /// **'Výborně!'**
  String get wellDone;

  /// No description provided for @lessonDone.
  ///
  /// In cs, this message translates to:
  /// **'Lekce hotová!'**
  String get lessonDone;

  /// No description provided for @taskWon.
  ///
  /// In cs, this message translates to:
  /// **'Hurá!'**
  String get taskWon;

  /// No description provided for @tryAgain.
  ///
  /// In cs, this message translates to:
  /// **'Zkusíme to znovu!'**
  String get tryAgain;

  /// No description provided for @botWon.
  ///
  /// In cs, this message translates to:
  /// **'Robůtek vyhrál. Hrajeme znovu!'**
  String get botWon;

  /// No description provided for @promoted.
  ///
  /// In cs, this message translates to:
  /// **'Proměna v královnu!'**
  String get promoted;

  /// No description provided for @lavaWarning.
  ///
  /// In cs, this message translates to:
  /// **'Au, láva!'**
  String get lavaWarning;

  /// No description provided for @tapTarget.
  ///
  /// In cs, this message translates to:
  /// **'Klepni na: {target}'**
  String tapTarget(String target);

  /// No description provided for @street.
  ///
  /// In cs, this message translates to:
  /// **'ulici {name}'**
  String street(String name);

  /// No description provided for @house.
  ///
  /// In cs, this message translates to:
  /// **'řadu {name}'**
  String house(String name);

  /// No description provided for @room.
  ///
  /// In cs, this message translates to:
  /// **'komnatu {name}'**
  String room(String name);

  /// No description provided for @dragHint.
  ///
  /// In cs, this message translates to:
  /// **'Přetáhni figurku na šachovnici'**
  String get dragHint;

  /// No description provided for @armies.
  ///
  /// In cs, this message translates to:
  /// **'Armády'**
  String get armies;

  /// No description provided for @myArmy.
  ///
  /// In cs, this message translates to:
  /// **'Moje armáda'**
  String get myArmy;

  /// No description provided for @rivalArmy.
  ///
  /// In cs, this message translates to:
  /// **'Soupeř'**
  String get rivalArmy;

  /// No description provided for @battleDemo.
  ///
  /// In cs, this message translates to:
  /// **'Zkušební bitva'**
  String get battleDemo;

  /// No description provided for @taskOf.
  ///
  /// In cs, this message translates to:
  /// **'Úkol {n} z {total}'**
  String taskOf(int n, int total);

  /// No description provided for @opponentThinking.
  ///
  /// In cs, this message translates to:
  /// **'Robůtek přemýšlí…'**
  String get opponentThinking;

  /// No description provided for @hallTitle.
  ///
  /// In cs, this message translates to:
  /// **'Síň slávy'**
  String get hallTitle;

  /// No description provided for @hallGolden.
  ///
  /// In cs, this message translates to:
  /// **'Zlatá šachovnice'**
  String get hallGolden;

  /// No description provided for @hallGoldenHint.
  ///
  /// In cs, this message translates to:
  /// **'64 nejslavnějších partií'**
  String get hallGoldenHint;

  /// No description provided for @hallMatches.
  ///
  /// In cs, this message translates to:
  /// **'Zápasy o korunu'**
  String get hallMatches;

  /// No description provided for @hallMatchesHint.
  ///
  /// In cs, this message translates to:
  /// **'Všechny zápasy o titul mistra světa'**
  String get hallMatchesHint;

  /// No description provided for @hallWomen.
  ///
  /// In cs, this message translates to:
  /// **'Šampionky'**
  String get hallWomen;

  /// No description provided for @hallWomenHint.
  ///
  /// In cs, this message translates to:
  /// **'Mistryně světa a jejich partie'**
  String get hallWomenHint;

  /// No description provided for @hallChallenge.
  ///
  /// In cs, this message translates to:
  /// **'Mistr a vyzyvatel'**
  String get hallChallenge;

  /// No description provided for @hallChallengeHint.
  ///
  /// In cs, this message translates to:
  /// **'Nejkrásnější výhry obou hráčů zápasu o titul {year}'**
  String hallChallengeHint(String year);

  /// No description provided for @hallStickers.
  ///
  /// In cs, this message translates to:
  /// **'{n} z {total}'**
  String hallStickers(int n, int total);

  /// No description provided for @hallFideLine.
  ///
  /// In cs, this message translates to:
  /// **'Titul FIDE 1993–2006'**
  String get hallFideLine;

  /// No description provided for @hallTiebreak.
  ///
  /// In cs, this message translates to:
  /// **'Rychlá partie'**
  String get hallTiebreak;

  /// No description provided for @replayCheck.
  ///
  /// In cs, this message translates to:
  /// **'Šach!'**
  String get replayCheck;

  /// No description provided for @replayMate.
  ///
  /// In cs, this message translates to:
  /// **'Mat!'**
  String get replayMate;

  /// No description provided for @replayCastle.
  ///
  /// In cs, this message translates to:
  /// **'Král se schoval do hradu!'**
  String get replayCastle;

  /// No description provided for @replaySacrifice.
  ///
  /// In cs, this message translates to:
  /// **'Odvážná oběť!'**
  String get replaySacrifice;

  /// No description provided for @replayEndMate.
  ///
  /// In cs, this message translates to:
  /// **'Mat! Bitva je vyhraná.'**
  String get replayEndMate;

  /// No description provided for @replayEndResign.
  ///
  /// In cs, this message translates to:
  /// **'Král se uklonil a podal korunu. Konec bitvy!'**
  String get replayEndResign;

  /// No description provided for @replayEndDraw.
  ///
  /// In cs, this message translates to:
  /// **'Remíza! Oba králové si podali ruce.'**
  String get replayEndDraw;

  /// No description provided for @replayEndUnfinished.
  ///
  /// In cs, this message translates to:
  /// **'Tahle bitva se ještě hraje.'**
  String get replayEndUnfinished;

  /// No description provided for @replayPlay.
  ///
  /// In cs, this message translates to:
  /// **'Přehrát'**
  String get replayPlay;

  /// No description provided for @replayPause.
  ///
  /// In cs, this message translates to:
  /// **'Pauza'**
  String get replayPause;

  /// No description provided for @replayNextBattle.
  ///
  /// In cs, this message translates to:
  /// **'Další bitva'**
  String get replayNextBattle;

  /// No description provided for @replayChronicle.
  ///
  /// In cs, this message translates to:
  /// **'Kronika'**
  String get replayChronicle;

  /// No description provided for @replayStepBack.
  ///
  /// In cs, this message translates to:
  /// **'Tah zpět'**
  String get replayStepBack;

  /// No description provided for @replayStepForward.
  ///
  /// In cs, this message translates to:
  /// **'Tah vpřed'**
  String get replayStepForward;

  /// No description provided for @replayMoveOf.
  ///
  /// In cs, this message translates to:
  /// **'Tah {n} z {total}'**
  String replayMoveOf(int n, int total);

  /// No description provided for @liveTitle.
  ///
  /// In cs, this message translates to:
  /// **'Právě se hraje'**
  String get liveTitle;

  /// No description provided for @liveSwitch.
  ///
  /// In cs, this message translates to:
  /// **'Partie z internetu'**
  String get liveSwitch;

  /// No description provided for @liveSwitchHint.
  ///
  /// In cs, this message translates to:
  /// **'Živé turnaje se stahují jen se zapnutým přepínačem.'**
  String get liveSwitchHint;

  /// No description provided for @liveNothing.
  ///
  /// In cs, this message translates to:
  /// **'Teď se nic nehraje.'**
  String get liveNothing;

  /// No description provided for @liveError.
  ///
  /// In cs, this message translates to:
  /// **'Nepodařilo se načíst. Zkus to později.'**
  String get liveError;

  /// No description provided for @liveOffline.
  ///
  /// In cs, this message translates to:
  /// **'Bez internetu: ukazuji, co je už stažené.'**
  String get liveOffline;

  /// No description provided for @liveGame.
  ///
  /// In cs, this message translates to:
  /// **'Partie {n}'**
  String liveGame(int n);

  /// No description provided for @settingsTitle.
  ///
  /// In cs, this message translates to:
  /// **'Nastavení'**
  String get settingsTitle;

  /// No description provided for @settingsBattles.
  ///
  /// In cs, this message translates to:
  /// **'Bitvy při braní'**
  String get settingsBattles;

  /// No description provided for @settingsBattlesHint.
  ///
  /// In cs, this message translates to:
  /// **'Vypnuté: sebraná figurka jen zmizí v obláčku.'**
  String get settingsBattlesHint;

  /// No description provided for @settingsClassic.
  ///
  /// In cs, this message translates to:
  /// **'Klasické šachové figurky'**
  String get settingsClassic;

  /// No description provided for @settingsClassicHint.
  ///
  /// In cs, this message translates to:
  /// **'V partiích místo postav armád.'**
  String get settingsClassicHint;

  /// No description provided for @settingsRate.
  ///
  /// In cs, this message translates to:
  /// **'Ohodnotit appku'**
  String get settingsRate;

  /// Settings switch: anonymous usage statistics on or off. Shown only in builds that can send them.
  ///
  /// In cs, this message translates to:
  /// **'Anonymní statistiky'**
  String get settingsStats;

  /// No description provided for @settingsStatsHint.
  ///
  /// In cs, this message translates to:
  /// **'Které lekce a obrazovky se používají, nic, co by vás identifikovalo. Pomáhá zlepšit appku.'**
  String get settingsStatsHint;

  /// No description provided for @parentGateTitle.
  ///
  /// In cs, this message translates to:
  /// **'Pro rodiče'**
  String get parentGateTitle;

  /// No description provided for @parentGateAsk.
  ///
  /// In cs, this message translates to:
  /// **'Kolik je {a} × {b}?'**
  String parentGateAsk(int a, int b);

  /// No description provided for @liveBadge.
  ///
  /// In cs, this message translates to:
  /// **'Živě'**
  String get liveBadge;

  /// No description provided for @liveSkip.
  ///
  /// In cs, this message translates to:
  /// **'Přeskočit'**
  String get liveSkip;

  /// No description provided for @liveTryOwn.
  ///
  /// In cs, this message translates to:
  /// **'Zkusím to sám'**
  String get liveTryOwn;

  /// No description provided for @liveAdviser.
  ///
  /// In cs, this message translates to:
  /// **'Rádce'**
  String get liveAdviser;

  /// No description provided for @liveBackToGame.
  ///
  /// In cs, this message translates to:
  /// **'Zpět k partii'**
  String get liveBackToGame;

  /// No description provided for @liveNewMove.
  ///
  /// In cs, this message translates to:
  /// **'Nový tah!'**
  String get liveNewMove;

  /// No description provided for @liveNewMoves.
  ///
  /// In cs, this message translates to:
  /// **'Nové tahy: {n}'**
  String liveNewMoves(int n);

  /// No description provided for @liveTimeTrouble.
  ///
  /// In cs, this message translates to:
  /// **'Dochází čas!'**
  String get liveTimeTrouble;

  /// No description provided for @liveAdviserThinking.
  ///
  /// In cs, this message translates to:
  /// **'Rádce ještě přemýšlí.'**
  String get liveAdviserThinking;

  /// No description provided for @liveAdviserContinue.
  ///
  /// In cs, this message translates to:
  /// **'Zkusím pokračovat sám'**
  String get liveAdviserContinue;

  /// No description provided for @liveAhead.
  ///
  /// In cs, this message translates to:
  /// **'Kdo vede'**
  String get liveAhead;

  /// No description provided for @liveClockApprox.
  ///
  /// In cs, this message translates to:
  /// **'Čas je přibližný'**
  String get liveClockApprox;

  /// No description provided for @liveReset.
  ///
  /// In cs, this message translates to:
  /// **'Od začátku'**
  String get liveReset;

  /// No description provided for @liveStartsAt.
  ///
  /// In cs, this message translates to:
  /// **'Začátek v {time}'**
  String liveStartsAt(String time);

  /// No description provided for @liveDepth.
  ///
  /// In cs, this message translates to:
  /// **'hloubka {n}'**
  String liveDepth(int n);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'gu',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'kn',
    'ko',
    'ml',
    'mr',
    'ms',
    'nb',
    'nl',
    'or',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sv',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
