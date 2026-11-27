// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'VI6: GTA 6 Cheats & Karte';

  @override
  String get tabHome => 'Start';

  @override
  String get tabMap => 'Karte';

  @override
  String get tabCheats => 'Cheats';

  @override
  String get tabSaved => 'Gespeichert';

  @override
  String get tabProfile => 'Profil';

  @override
  String get leonidaGuide => 'LEONIDA-GUIDE';

  @override
  String get searchPlaceholder => 'Fahrzeuge, Waffen, Cheats, Orte suchen…';

  @override
  String get exploreLeonida => 'Leonida erkunden';

  @override
  String get exploreLeonidaSub =>
      'Region antippen, um direkt zur Karte zu springen';

  @override
  String get openMap => 'Karte öffnen';

  @override
  String get catalogue => 'Katalog';

  @override
  String get catalogueSub => '14 Kategorien • Kompletter Guide';

  @override
  String get collected => 'Gesammelt';

  @override
  String get saved => 'Gespeichert';

  @override
  String get myPins => 'Meine Pins';

  @override
  String get chapter => 'Kapitel';

  @override
  String get cheatCodes => 'CHEAT-CODES';

  @override
  String get searchCheatsHint => 'Cheats suchen (Unbesiegbar, Fahndung, Auto…)';

  @override
  String get trophyFootnote =>
      'Cheats werden nicht gespeichert und deaktivieren Trophäen.';

  @override
  String get howCheatsWork => 'SO FUNKTIONIEREN CHEATS';

  @override
  String get copySequence => 'Code kopieren';

  @override
  String get details => 'Details';

  @override
  String get myStuff => 'MEINE SAMMLUNG';

  @override
  String get collection => 'Sammlung';

  @override
  String get profileAndSettings => 'PROFIL & EINSTELLUNGEN';

  @override
  String get gameSetup => 'Spiel-Setup';

  @override
  String get consoleController => 'Konsole / Controller';

  @override
  String get editionOwned => 'Edition';

  @override
  String get protagonistPref => 'Protagonist';

  @override
  String get storyProgress => 'Story-Fortschritt';

  @override
  String get alwaysRevealSpoilers => 'Spoiler immer anzeigen';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get communitySpawns => 'Community-Spawns';

  @override
  String get submitSpawn => 'Spawn-Ort hinzufügen';

  @override
  String get mySubmissions => 'Meine Einträge';

  @override
  String get appAndData => 'App & Daten';

  @override
  String get replayTour => 'Einführung wiederholen';

  @override
  String get resetLocalData => 'Lokale Daten zurücksetzen';

  @override
  String get skipIntro => 'Überspringen';

  @override
  String get continueLabel => 'WEITER';

  @override
  String get startExploring => 'LOS GEHT\'S';

  @override
  String get onboardingHeroTitle => 'ALLES IN LEONIDA';

  @override
  String get onboardingHeroBody =>
      'Spawns, Sammelobjekte, Cheats, Autos & Waffen in einer App. Extras gratis per Video freischalten.';

  @override
  String get onboardingMapTitle => 'KARTE, FILTER & EIGENE PINS';

  @override
  String get onboardingMapBody =>
      'Zoome von Mount Kalaga bis zu den Leonida Keys und setze farbige Pins.';

  @override
  String get onboardingCollectTitle => 'DEINE 100 % IM BLICK';

  @override
  String get onboardingCollectBody =>
      'Speichere Cheats, Autos, Tiere, erstelle Sammelkarten und schütze dich vor Spoilern.';

  @override
  String get pickYourConsole => 'KONSOLE WÄHLEN';

  @override
  String get yourEdition => 'DEINE EDITION';

  @override
  String get rewardedUnlocksTitle => 'KOSTENLOSE FREISCHALTUNGEN';

  @override
  String get rewardedUnlocksSub =>
      'Kein Kauf nötig — 3 optionale kurze Videos für dauerhafte Freischaltung';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Video ansehen ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Dauerhaft freigeschaltet';

  @override
  String get freeLimitReachedTitle => 'Gratis-Limit erreicht';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Gratis-Limit ($limit) erreicht. Sieh $remaining kurzes Video für dauerhafte Freischaltung.';
  }

  @override
  String get adPolicyNotice =>
      '100 % optional: Fortschritt wird nach jedem Video sofort gespeichert (0/3 → 3/3).';

  @override
  String get adRoutingLabel => 'Anzeigen-Routing';

  @override
  String get perkUnlimitedSavesTitle => 'Unbegrenzte Favoriten & Sammlung';

  @override
  String get perkUnlimitedSavesDesc =>
      'Unbegrenzt Autos, Waffen, Orte & Cheats speichern (gratis: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Unbegrenzte Karten-Pins';

  @override
  String get perkUnlimitedPinsDesc =>
      'Unbegrenzt eigene farbige Pins auf der Karte setzen (gratis: 3)';

  @override
  String get perkShareCardsTitle => 'Foil-Sammelkarten';

  @override
  String get perkShareCardsDesc =>
      'Ocean Neon & Sunset Gold Kartendesigns freischalten';

  @override
  String get perkMapFiltersTitle => 'Pro-Kartenfilter & eigene Spawns';

  @override
  String get perkMapFiltersDesc =>
      'Gefundene ausblenden & eigene Fundorte eintragen';

  @override
  String get loadingAd => 'Video wird geladen…';

  @override
  String get adUnavailable =>
      'Derzeit kein Video verfügbar. Bitte später erneut versuchen.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Fortschritt gespeichert! $watched/$required Videos angesehen.';
  }

  @override
  String get perkUnlockedToast => 'Funktion dauerhaft freigeschaltet!';

  @override
  String get mapFilters => 'KARTENFILTER';

  @override
  String get showAll => 'Alle zeigen';

  @override
  String get hideAll => 'Alle ausblenden';

  @override
  String get longPressToPin => 'Gedrückt halten für Pin';

  @override
  String get shareCard => 'SAMMELKARTE';

  @override
  String get copyAndShare => 'KOPIEREN & TEILEN';

  @override
  String get spoilerShield => 'SPOILER-SCHUTZ';

  @override
  String get tapToReveal => 'Zum Anzeigen tippen';

  @override
  String get gotIt => 'VERSTANDEN';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'SPEICHERN';

  @override
  String get rateTitle => 'Gefällt dir VI6?';

  @override
  String get rateBody =>
      'Deine 5-Sterne-Bewertung hilft anderen Leonida-Spielern!';

  @override
  String get rateNow => '5 Sterne geben';

  @override
  String get rateLater => 'Später';

  @override
  String get rateMenuLabel => 'VI6 bewerten';
}
