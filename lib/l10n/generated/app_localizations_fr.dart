// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'VI6 : Codes et Carte GTA 6';

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabMap => 'Carte';

  @override
  String get tabCheats => 'Codes';

  @override
  String get tabSaved => 'Favoris';

  @override
  String get tabProfile => 'Profil';

  @override
  String get leonidaGuide => 'GUIDE DE LEONIDA';

  @override
  String get searchPlaceholder => 'Chercher véhicules, armes, codes, lieux…';

  @override
  String get exploreLeonida => 'Explorer Leonida';

  @override
  String get exploreLeonidaSub => 'Touchez une région pour ouvrir la carte';

  @override
  String get openMap => 'Ouvrir la Carte';

  @override
  String get catalogue => 'Catalogue';

  @override
  String get catalogueSub => '14 catégories • Guide complet';

  @override
  String get collected => 'Collectés';

  @override
  String get saved => 'Favoris';

  @override
  String get myPins => 'Mes Repères';

  @override
  String get chapter => 'Chapitre';

  @override
  String get cheatCodes => 'CODES DE TRICHE';

  @override
  String get searchCheatsHint =>
      'Chercher un code (invincible, police, voiture…)';

  @override
  String get trophyFootnote =>
      'Les codes ne se sauvegardent pas et désactivent les trophées.';

  @override
  String get howCheatsWork => 'COMMENT MARCHENT LES CODES';

  @override
  String get copySequence => 'Copier le code';

  @override
  String get details => 'Détails';

  @override
  String get myStuff => 'MA COLLECTION';

  @override
  String get collection => 'Collection';

  @override
  String get profileAndSettings => 'PROFIL & PARAMÈTRES';

  @override
  String get gameSetup => 'Configuration';

  @override
  String get consoleController => 'Console / Manette';

  @override
  String get editionOwned => 'Édition';

  @override
  String get protagonistPref => 'Protagoniste';

  @override
  String get storyProgress => 'Avancement Histoire';

  @override
  String get alwaysRevealSpoilers => 'Toujours afficher les spoilers';

  @override
  String get language => 'Langue';

  @override
  String get systemDefault => 'Système';

  @override
  String get communitySpawns => 'Lieux Communautaires';

  @override
  String get submitSpawn => 'Proposer un lieu';

  @override
  String get mySubmissions => 'Mes propositions';

  @override
  String get appAndData => 'App et Données';

  @override
  String get replayTour => 'Revoir la présentation';

  @override
  String get resetLocalData => 'Réinitialiser les données';

  @override
  String get skipIntro => 'Passer';

  @override
  String get continueLabel => 'CONTINUER';

  @override
  String get startExploring => 'EXPLORER';

  @override
  String get onboardingHeroTitle => 'TOUT SUR LEONIDA';

  @override
  String get onboardingHeroBody =>
      'Lieux, collectibles, codes, voitures et armes dans une seule app. Débloquez des bonus gratuitement.';

  @override
  String get onboardingMapTitle => 'CARTE, FILTRES ET REPÈRES';

  @override
  String get onboardingMapBody =>
      'Zoomez de Mount Kalaga aux Leonida Keys et placez vos repères colorés.';

  @override
  String get onboardingCollectTitle => 'SUIVEZ VOTRE 100 %';

  @override
  String get onboardingCollectBody =>
      'Sauvegardez codes, véhicules, faune et créez vos cartes à partager.';

  @override
  String get pickYourConsole => 'CHOISISSEZ VOTRE CONSOLE';

  @override
  String get yourEdition => 'VOTRE ÉDITION';

  @override
  String get rewardedUnlocksTitle => 'DÉBLOCAGES GRATUITS';

  @override
  String get rewardedUnlocksSub =>
      'Sans achat — regardez 3 courtes vidéos optionnelles pour débloquer à vie';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Voir vidéo ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Débloqué à vie';

  @override
  String get freeLimitReachedTitle => 'Limite gratuite atteinte';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Limite gratuite ($limit) atteinte. Regardez $remaining vidéo(s) pour débloquer gratuitement à vie.';
  }

  @override
  String get adPolicyNotice =>
      '100 % optionnel : progression sauvegardée après chaque vidéo (0/3 → 3/3).';

  @override
  String get adRoutingLabel => 'Routage Publicitaire';

  @override
  String get perkUnlimitedSavesTitle => 'Favoris et Collection Illimités';

  @override
  String get perkUnlimitedSavesDesc =>
      'Enregistrez sans limite véhicules, armes et codes (gratuit : 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Repères de Carte Illimités';

  @override
  String get perkUnlimitedPinsDesc =>
      'Placez des repères colorés illimités sur Leonida (gratuit : 3)';

  @override
  String get perkShareCardsTitle => 'Cartes Holographiques';

  @override
  String get perkShareCardsDesc =>
      'Débloquez les thèmes Ocean Neon et Sunset Gold';

  @override
  String get perkMapFiltersTitle => 'Filtres Pro et Ajout de Lieux';

  @override
  String get perkMapFiltersDesc =>
      'Masquez les trouvés et ajoutez vos propres spawns';

  @override
  String get loadingAd => 'Chargement de la vidéo…';

  @override
  String get adUnavailable =>
      'Aucune vidéo disponible pour l’instant. Réessayez.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Progression enregistrée ! $watched/$required vidéos vues.';
  }

  @override
  String get perkUnlockedToast => 'Fonctionnalité débloquée à vie !';

  @override
  String get mapFilters => 'FILTRES CARTE';

  @override
  String get showAll => 'Tout afficher';

  @override
  String get hideAll => 'Tout masquer';

  @override
  String get longPressToPin => 'Appui long pour placer un repère';

  @override
  String get shareCard => 'CARTE';

  @override
  String get copyAndShare => 'COPIER ET PARTAGER';

  @override
  String get spoilerShield => 'ANTI-SPOILER';

  @override
  String get tapToReveal => 'Toucher pour révéler';

  @override
  String get gotIt => 'COMPRIS';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'ENREGISTRER';

  @override
  String get rateTitle => 'Vous aimez VI6 ?';

  @override
  String get rateBody =>
      'Votre avis 5 étoiles aide les autres joueurs de Leonida !';

  @override
  String get rateNow => 'Noter 5 étoiles';

  @override
  String get rateLater => 'Plus tard';

  @override
  String get rateMenuLabel => 'Noter VI6';
}
