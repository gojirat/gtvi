// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'VI6: Kody i Mapa do GTA 6';

  @override
  String get tabHome => 'Start';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabCheats => 'Kody';

  @override
  String get tabSaved => 'Zapisane';

  @override
  String get tabProfile => 'Profil';

  @override
  String get leonidaGuide => 'PRZEWODNIK LEONIDA';

  @override
  String get searchPlaceholder => 'Szukaj aut, broni, kodów, miejsc…';

  @override
  String get exploreLeonida => 'Odkrywaj Leonidę';

  @override
  String get exploreLeonidaSub => 'Dotknij regionu, aby przejść na mapę';

  @override
  String get openMap => 'Otwórz Mapę';

  @override
  String get catalogue => 'Katalog';

  @override
  String get catalogueSub => '14 kategorii • Pełny przewodnik';

  @override
  String get collected => 'Zebrane';

  @override
  String get saved => 'Zapisane';

  @override
  String get myPins => 'Moje Piny';

  @override
  String get chapter => 'Rozdział';

  @override
  String get cheatCodes => 'KODY DO GRY';

  @override
  String get searchCheatsHint =>
      'Szukaj kodów (nieśmiertelność, policja, auto…)';

  @override
  String get trophyFootnote =>
      'Kody nie zapisują się i wyłączają trofea w tej sesji.';

  @override
  String get howCheatsWork => 'JAK DZIAŁAJĄ KODY';

  @override
  String get copySequence => 'Kopiuj kod';

  @override
  String get details => 'Szczegóły';

  @override
  String get myStuff => 'MOJE ZASOBY';

  @override
  String get collection => 'Kolekcja';

  @override
  String get profileAndSettings => 'PROFIL I USTAWIENIA';

  @override
  String get gameSetup => 'Ustawienia gry';

  @override
  String get consoleController => 'Konsola / Pad';

  @override
  String get editionOwned => 'Edycja';

  @override
  String get protagonistPref => 'Bohater';

  @override
  String get storyProgress => 'Postęp fabuły';

  @override
  String get alwaysRevealSpoilers => 'Zawsze pokazuj spoilery';

  @override
  String get language => 'Język';

  @override
  String get systemDefault => 'Domyślny';

  @override
  String get communitySpawns => 'Punkty społeczności';

  @override
  String get submitSpawn => 'Dodaj punkt na mapie';

  @override
  String get mySubmissions => 'Moje zgłoszenia';

  @override
  String get appAndData => 'Aplikacja i dane';

  @override
  String get replayTour => 'Powtórz samouczek';

  @override
  String get resetLocalData => 'Resetuj dane lokalne';

  @override
  String get skipIntro => 'Pomiń';

  @override
  String get continueLabel => 'DALEJ';

  @override
  String get startExploring => 'ZACZNIJ';

  @override
  String get onboardingHeroTitle => 'WSZYSTKO W LEONIDZIE';

  @override
  String get onboardingHeroBody =>
      'Punkty, znajdźki, kody, auta i bronie w jednej aplikacji. Odblokuj dodatki za darmo.';

  @override
  String get onboardingMapTitle => 'MAPA, FILTRY I TWOJE PINY';

  @override
  String get onboardingMapBody =>
      'Przeglądaj Leonidę od Mount Kalaga po Leonida Keys i dodawaj własne piny.';

  @override
  String get onboardingCollectTitle => 'ŚLEDŹ SWOJE 100%';

  @override
  String get onboardingCollectBody =>
      'Zapisuj kody, pojazdy, zwierzęta i chroń się przed spoilerami.';

  @override
  String get pickYourConsole => 'WYBIERZ KONSOLĘ';

  @override
  String get yourEdition => 'TWOJA EDYCJA';

  @override
  String get rewardedUnlocksTitle => 'DARMOWE ODBLOKOWANIA';

  @override
  String get rewardedUnlocksSub =>
      'Bez opłat — obejrzyj 3 krótkie filmy, aby odblokować na stałe';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Obejrzyj film ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Odblokowano na stałe';

  @override
  String get freeLimitReachedTitle => 'Osiągnięto darmowy limit';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Osiągnięto limit ($limit). Obejrzyj $remaining film(y), aby odblokować na zawsze za darmo.';
  }

  @override
  String get adPolicyNotice =>
      '100% opcjonalne: postęp zapisuje się po każdym filmie (0/3 → 3/3).';

  @override
  String get adRoutingLabel => 'Routing Reklam';

  @override
  String get perkUnlimitedSavesTitle => 'Nielimitowane zapisy i kolekcja';

  @override
  String get perkUnlimitedSavesDesc =>
      'Zapisuj bez limitu auta, bronie i kody (darmowy limit: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Nielimitowane piny na mapie';

  @override
  String get perkUnlimitedPinsDesc =>
      'Dodawaj dowolną liczbę kolorowych pinów (darmowy limit: 3)';

  @override
  String get perkShareCardsTitle => 'Karty Holograficzne';

  @override
  String get perkShareCardsDesc => 'Odblokuj style Ocean Neon i Sunset Gold';

  @override
  String get perkMapFiltersTitle => 'Filtry Pro i własne punkty';

  @override
  String get perkMapFiltersDesc => 'Ukrywaj znalezione i dodawaj własne spawny';

  @override
  String get loadingAd => 'Ładowanie filmu…';

  @override
  String get adUnavailable =>
      'Brak dostępnego filmu. Spróbuj ponownie za chwilę.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Zapisano postęp! Obejrzano $watched/$required.';
  }

  @override
  String get perkUnlockedToast => 'Funkcja odblokowana na stałe!';

  @override
  String get mapFilters => 'FILTRY MAPY';

  @override
  String get showAll => 'Pokaż wszystko';

  @override
  String get hideAll => 'Ukryj wszystko';

  @override
  String get longPressToPin => 'Przytrzymaj, aby dodać pin';

  @override
  String get shareCard => 'KARTA';

  @override
  String get copyAndShare => 'KOPIUJ I UDOSTĘPNIJ';

  @override
  String get spoilerShield => 'OSŁONA SPOILERÓW';

  @override
  String get tapToReveal => 'Dotknij, aby odsłonić';

  @override
  String get gotIt => 'ROZUMIEM';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'ZAPISZ';

  @override
  String get rateTitle => 'Podoba Ci się VI6?';

  @override
  String get rateBody =>
      'Twoja ocena 5 gwiazdek pomaga innym graczom w Leonidzie!';

  @override
  String get rateNow => 'Oceń na 5 ★';

  @override
  String get rateLater => 'Później';

  @override
  String get rateMenuLabel => 'Oceń VI6';
}
