// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'சதுரங்க ராஜ்ஜியம்';

  @override
  String get mapTitle => 'ராஜ்ஜியம்';

  @override
  String get comingSoon => 'விரைவில்';

  @override
  String get locked => 'பூட்டப்பட்டுள்ளது';

  @override
  String get start => 'விளையாடு!';

  @override
  String get again => 'மீண்டும்';

  @override
  String get next => 'அடுத்து';

  @override
  String get back => 'பின்';

  @override
  String get yes => 'ஆம்';

  @override
  String get no => 'இல்லை';

  @override
  String get wellDone => 'அருமை!';

  @override
  String get lessonDone => 'பாடம் முடிந்தது!';

  @override
  String get taskWon => 'ஹூரே!';

  @override
  String get tryAgain => 'மீண்டும் முயற்சிப்போம்!';

  @override
  String get botWon => 'ரோபோ வென்றது. மீண்டும் விளையாடுவோம்!';

  @override
  String get promoted => 'அவள் ராணி ஆகிவிட்டாள்!';

  @override
  String get lavaWarning => 'அச்சோ, எரிமலைக் குழம்பு!';

  @override
  String tapTarget(String target) {
    return 'தொடு: $target';
  }

  @override
  String street(String name) {
    return 'தெரு $name';
  }

  @override
  String house(String name) {
    return 'வரிசை $name';
  }

  @override
  String room(String name) {
    return 'அறை $name';
  }

  @override
  String get dragHint => 'காயை பலகையில் இழுத்து வை';

  @override
  String get armies => 'படைகள்';

  @override
  String get myArmy => 'என் படை';

  @override
  String get rivalArmy => 'எதிராளி';

  @override
  String get battleDemo => 'சோதனைப் போர்';

  @override
  String taskOf(int n, int total) {
    return 'பணி $n/$total';
  }

  @override
  String get opponentThinking => 'ரோபோ யோசிக்கிறது…';

  @override
  String get hallTitle => 'புகழ் மண்டபம்';

  @override
  String get hallGolden => 'தங்கப் பலகை';

  @override
  String get hallGoldenHint => 'மிகப் புகழ்பெற்ற 64 ஆட்டங்கள்';

  @override
  String get hallMatches => 'மகுடத்துக்கான போட்டிகள்';

  @override
  String get hallMatchesHint =>
      'உலக சாம்பியன் பட்டத்துக்கான எல்லாப் போட்டிகளும்';

  @override
  String get hallWomen => 'சாம்பியன் பெண்கள்';

  @override
  String get hallWomenHint => 'பெண் உலக சாம்பியன்களும் அவர்களின் ஆட்டங்களும்';

  @override
  String get hallChallenge => 'சாம்பியனும் சவால் விடுபவரும்';

  @override
  String hallChallengeHint(String year) {
    return '$year பட்டப் போட்டியின் இரு வீரர்களின் மிக அழகான வெற்றிகள்';
  }

  @override
  String hallStickers(int n, int total) {
    return '$total-இல் $n';
  }

  @override
  String get hallFideLine => 'ஃபிடே பட்டம் 1993–2006';

  @override
  String get hallTiebreak => 'விரைவு ஆட்டம்';

  @override
  String get replayCheck => 'செக்!';

  @override
  String get replayMate => 'செக்மேட்!';

  @override
  String get replayCastle => 'ராஜா கோட்டைக்குள் ஒளிந்துகொண்டான்!';

  @override
  String get replaySacrifice => 'தைரியமான தியாகம்!';

  @override
  String get replayEndMate => 'செக்மேட்! போரில் வெற்றி.';

  @override
  String get replayEndResign =>
      'ராஜா தலை வணங்கி தன் கிரீடத்தைக் கொடுத்தான். போர் முடிந்தது!';

  @override
  String get replayEndDraw => 'சமநிலை! இரண்டு ராஜாக்களும் கை குலுக்கினர்.';

  @override
  String get replayEndUnfinished =>
      'இந்தப் போர் இன்னும் நடந்துகொண்டிருக்கிறது.';

  @override
  String get replayPlay => 'இயக்கு';

  @override
  String get replayPause => 'இடைநிறுத்து';

  @override
  String get replayNextBattle => 'அடுத்த போர்';

  @override
  String get replayChronicle => 'நாளேடு';

  @override
  String get replayStepBack => 'ஒரு நகர்வு பின்னால்';

  @override
  String get replayStepForward => 'ஒரு நகர்வு முன்னால்';

  @override
  String replayMoveOf(int n, int total) {
    return '$total-இல் $n-வது நகர்வு';
  }

  @override
  String get liveTitle => 'இப்போது விளையாடுகிறார்கள்';

  @override
  String get liveSwitch => 'இணையத்திலிருந்து ஆட்டங்கள்';

  @override
  String get liveSwitchHint =>
      'இது இயக்கத்தில் இருக்கும்போது மட்டுமே நேரடிப் போட்டிகள் பதிவிறக்கப்படும்.';

  @override
  String get liveNothing => 'இப்போது எதுவும் விளையாடப்படவில்லை.';

  @override
  String get liveError => 'ஏற்ற முடியவில்லை. பிறகு மீண்டும் முயற்சி செய்.';

  @override
  String get liveOffline =>
      'இணையம் இல்லை: ஏற்கெனவே பதிவிறக்கியதைக் காட்டுகிறேன்.';

  @override
  String liveGame(int n) {
    return 'ஆட்டம் $n';
  }

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsBattles => 'காய் வெட்டும்போது போர்';

  @override
  String get settingsBattlesHint =>
      'அணைத்தால்: வெட்டப்பட்ட காய் மேகத்தில் மறைந்துவிடும், அவ்வளவுதான்.';

  @override
  String get settingsClassic => 'கிளாசிக் சதுரங்கக் காய்கள்';

  @override
  String get settingsClassicHint =>
      'ஆட்டங்களில் படைகளின் பாத்திரங்களுக்குப் பதிலாக.';

  @override
  String get settingsRate => 'செயலியை மதிப்பிடுங்கள்';

  @override
  String get settingsStats => 'அநாமதேய புள்ளிவிவரங்கள்';

  @override
  String get settingsStatsHint =>
      'எந்தப் பாடங்களும் திரைகளும் பயன்படுத்தப்படுகின்றன, உங்களை அடையாளம் காட்டும் எதுவும் இல்லை. செயலியை மேம்படுத்த உதவுகிறது.';

  @override
  String get parentGateTitle => 'பெற்றோருக்கு';

  @override
  String parentGateAsk(int a, int b) {
    return '$a × $b எவ்வளவு?';
  }

  @override
  String get liveBadge => 'நேரலை';

  @override
  String get liveSkip => 'தவிர்';

  @override
  String get liveTryOwn => 'நானே முயல்கிறேன்';

  @override
  String get liveAdviser => 'ஆலோசகர்';

  @override
  String get liveBackToGame => 'ஆட்டத்துக்குத் திரும்பு';

  @override
  String get liveNewMove => 'புதிய நகர்வு!';

  @override
  String liveNewMoves(int n) {
    return 'புதிய நகர்வுகள்: $n';
  }

  @override
  String get liveTimeTrouble => 'நேரம் முடிகிறது!';

  @override
  String get liveAdviserThinking => 'ஆலோசகர் இன்னும் யோசிக்கிறார்.';

  @override
  String get liveAdviserContinue => 'நானே தொடர்கிறேன்';

  @override
  String get liveAhead => 'யார் முன்னிலையில்';

  @override
  String get liveClockApprox => 'நேரம் தோராயமானது';

  @override
  String get liveReset => 'தொடக்கத்திலிருந்து';

  @override
  String liveStartsAt(String time) {
    return '$timeக்கு தொடக்கம்';
  }

  @override
  String liveDepth(int n) {
    return 'ஆழம் $n';
  }
}
