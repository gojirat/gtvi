// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

  @override
  String get appName => 'VI6: GTA 6 Cheats & Mapa';

  @override
  String get tabHome => 'Home';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabCheats => 'Cheats';

  @override
  String get tabSaved => 'Naka-save';

  @override
  String get tabProfile => 'Profile';

  @override
  String get leonidaGuide => 'GABAY SA LEONIDA';

  @override
  String get searchPlaceholder => 'Maghanap ng sasakyan, baril, cheat, lugar…';

  @override
  String get exploreLeonida => 'Galugarin ang Leonida';

  @override
  String get exploreLeonidaSub => 'I-tap ang rehiyon para pumunta sa mapa';

  @override
  String get openMap => 'Buksan ang Mapa';

  @override
  String get catalogue => 'Katalogo';

  @override
  String get catalogueSub => '14 kategorya • Kumpletong gabay';

  @override
  String get collected => 'Nakolekta';

  @override
  String get saved => 'Naka-save';

  @override
  String get myPins => 'Mga Pin Ko';

  @override
  String get chapter => 'Kabanata';

  @override
  String get cheatCodes => 'MGA CHEAT CODE';

  @override
  String get searchCheatsHint =>
      'Maghanap ng cheat (invincible, wanted, kotse…)';

  @override
  String get trophyFootnote =>
      'Hindi nase-save ang cheats at pinapatay nito ang trophies sa session.';

  @override
  String get howCheatsWork => 'PAANO GUMAGANA ANG CHEATS';

  @override
  String get copySequence => 'Kopyahin ang code';

  @override
  String get details => 'Detalye';

  @override
  String get myStuff => 'MGA GAMIT KO';

  @override
  String get collection => 'Koleksyon';

  @override
  String get profileAndSettings => 'PROFILE AT SETTINGS';

  @override
  String get gameSetup => 'Setup ng Laro';

  @override
  String get consoleController => 'Console / Controller';

  @override
  String get editionOwned => 'Edisyon';

  @override
  String get protagonistPref => 'Pangunahing Karakter';

  @override
  String get storyProgress => 'Progreso ng Kwento';

  @override
  String get alwaysRevealSpoilers => 'Palaging ipakita ang spoiler';

  @override
  String get language => 'Wika';

  @override
  String get systemDefault => 'Default ng System';

  @override
  String get communitySpawns => 'Mga Spawn ng Komunidad';

  @override
  String get submitSpawn => 'Magdagdag ng Spawn sa Mapa';

  @override
  String get mySubmissions => 'Mga Ipinasa Ko';

  @override
  String get appAndData => 'App at Data';

  @override
  String get replayTour => 'Ulitin ang Welcome Tour';

  @override
  String get resetLocalData => 'I-reset ang Lokal na Data';

  @override
  String get skipIntro => 'Laktawan';

  @override
  String get continueLabel => 'MAGPATULOY';

  @override
  String get startExploring => 'MAGSIMULA';

  @override
  String get onboardingHeroTitle => 'LAHAT SA LEONIDA';

  @override
  String get onboardingHeroBody =>
      'Spawns, collectibles, cheats, sasakyan at baril sa isang app. I-unlock nang libre sa pamamagitan ng video.';

  @override
  String get onboardingMapTitle => 'MAPA, FILTERS AT MGA PIN MO';

  @override
  String get onboardingMapBody =>
      'I-zoom ang Leonida mula Mount Kalaga hanggang Leonida Keys at maglagay ng sariling pin.';

  @override
  String get onboardingCollectTitle => 'I-TRACK ANG 100% MO';

  @override
  String get onboardingCollectBody =>
      'I-save ang cheats, kotse, hayop, gumawa ng share cards at iwasan ang spoiler.';

  @override
  String get pickYourConsole => 'PILIIN ANG CONSOLE';

  @override
  String get yourEdition => 'IYONG EDISYON';

  @override
  String get rewardedUnlocksTitle => 'LIBRENG UNLOCKS';

  @override
  String get rewardedUnlocksSub =>
      'Walang bayad — manood ng 3 maikling video para ma-unlock nang permanente';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Manood ng video ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Na-unlock Nang Permanente';

  @override
  String get freeLimitReachedTitle => 'Naabot ang Libreng Limit';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Naabot mo ang limit ($limit). Manood ng $remaining video para ma-unlock nang libre habambuhay.';
  }

  @override
  String get adPolicyNotice =>
      '100% opsyonal: nase-save agad ang progreso bawat video (0/3 → 3/3).';

  @override
  String get adRoutingLabel => 'Ad Network Routing';

  @override
  String get perkUnlimitedSavesTitle => 'Unlimited na Saves at Koleksyon';

  @override
  String get perkUnlimitedSavesDesc =>
      'Mag-save ng kahit ilang sasakyan, baril at cheat (libre: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Unlimited na Personal Map Pins';

  @override
  String get perkUnlimitedPinsDesc =>
      'Maglagay ng kahit ilang pin sa mapa ng Leonida (libre: 3)';

  @override
  String get perkShareCardsTitle => 'Foil Share Card Finishes';

  @override
  String get perkShareCardsDesc =>
      'I-unlock ang Ocean Neon at Sunset Gold na card';

  @override
  String get perkMapFiltersTitle => 'Pro Map Filters at Spawn Submissions';

  @override
  String get perkMapFiltersDesc =>
      'Itago ang nahanap na spawns at magdagdag ng sarili';

  @override
  String get loadingAd => 'Naglo-load ng video…';

  @override
  String get adUnavailable =>
      'Walang video ngayon. Pakisubukan muli maya-maya.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Nai-save ang progreso! $watched/$required video ang napanood.';
  }

  @override
  String get perkUnlockedToast => 'Na-unlock na nang permanente!';

  @override
  String get mapFilters => 'MGA FILTER NG MAPA';

  @override
  String get showAll => 'Ipakita Lahat';

  @override
  String get hideAll => 'Itago Lahat';

  @override
  String get longPressToPin => 'Pindutin nang matagal para mag-pin';

  @override
  String get shareCard => 'SHARE CARD';

  @override
  String get copyAndShare => 'KOPYAHIN AT I-SHARE';

  @override
  String get spoilerShield => 'SPOILER SHIELD';

  @override
  String get tapToReveal => 'I-tap para makita';

  @override
  String get gotIt => 'NAKUHA KO';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get save => 'I-SAVE';

  @override
  String get rateTitle => 'Nagustuhan mo ba ang VI6?';

  @override
  String get rateBody =>
      'Ang 5-star review mo ay malaking tulong sa Leonida community!';

  @override
  String get rateNow => 'Mag-rate ng 5 Stars';

  @override
  String get rateLater => 'Mamaya na';

  @override
  String get rateMenuLabel => 'I-rate ang VI6';
}
