// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'VI6: Trucos y Mapa de GTA 6';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabCheats => 'Trucos';

  @override
  String get tabSaved => 'Guardados';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get leonidaGuide => 'GUÍA DE LEONIDA';

  @override
  String get searchPlaceholder => 'Buscar autos, armas, trucos, ubicaciones…';

  @override
  String get exploreLeonida => 'Explora Leonida';

  @override
  String get exploreLeonidaSub =>
      'Toca una región para saltar al mapa interactivo';

  @override
  String get openMap => 'Abrir Mapa';

  @override
  String get catalogue => 'Catálogo';

  @override
  String get catalogueSub => '14 categorías • Guía completa de Leonida';

  @override
  String get collected => 'Coleccionado';

  @override
  String get saved => 'Guardado';

  @override
  String get myPins => 'Mis Pines';

  @override
  String get chapter => 'Capítulo';

  @override
  String get cheatCodes => 'TRUCOS Y CÓDIGOS';

  @override
  String get searchCheatsHint => 'Buscar trucos (invencible, policía, auto…)';

  @override
  String get trophyFootnote =>
      'Los trucos no se guardan y desactivan trofeos en la sesión.';

  @override
  String get howCheatsWork => 'CÓMO FUNCIONAN LOS TRUCOS';

  @override
  String get copySequence => 'Copiar código';

  @override
  String get details => 'Detalles';

  @override
  String get myStuff => 'MI COLECCIÓN';

  @override
  String get collection => 'Colección';

  @override
  String get profileAndSettings => 'PERFIL Y AJUSTES';

  @override
  String get gameSetup => 'Configuración del Juego';

  @override
  String get consoleController => 'Consola / Mando';

  @override
  String get editionOwned => 'Edición';

  @override
  String get protagonistPref => 'Protagonista';

  @override
  String get storyProgress => 'Progreso de Historia';

  @override
  String get alwaysRevealSpoilers => 'Mostrar siempre spoilers';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado';

  @override
  String get communitySpawns => 'Ubicaciones de la Comunidad';

  @override
  String get submitSpawn => 'Enviar ubicación en el mapa';

  @override
  String get mySubmissions => 'Mis envíos';

  @override
  String get appAndData => 'App y Datos';

  @override
  String get replayTour => 'Ver guía inicial';

  @override
  String get resetLocalData => 'Restablecer datos locales';

  @override
  String get skipIntro => 'Omitir';

  @override
  String get continueLabel => 'CONTINUAR';

  @override
  String get startExploring => 'EMPEZAR A EXPLORAR';

  @override
  String get onboardingHeroTitle => 'TODO SOBRE LEONIDA';

  @override
  String get onboardingHeroBody =>
      'Ubicaciones, coleccionables, trucos, autos y armas en una sola app. Desbloquea extras gratis viendo videos.';

  @override
  String get onboardingMapTitle => 'MAPA, FILTROS Y TUS PINES';

  @override
  String get onboardingMapBody =>
      'Explora desde Mount Kalaga hasta los Cayos de Leonida con pines personalizados.';

  @override
  String get onboardingCollectTitle => 'REGISTRA TU 100%';

  @override
  String get onboardingCollectBody =>
      'Guarda trucos, vehículos, fauna, tarjetas coleccionables y protege tus spoilers.';

  @override
  String get pickYourConsole => 'ELIGE TU CONSOLA';

  @override
  String get yourEdition => 'TU EDICIÓN';

  @override
  String get rewardedUnlocksTitle => 'DESBLOQUEOS GRATIS';

  @override
  String get rewardedUnlocksSub =>
      'Sin compras — mira 3 videos cortos opcionales para desbloquear para siempre';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Ver video ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Desbloqueado para siempre';

  @override
  String get freeLimitReachedTitle => 'Límite gratuito alcanzado';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Alcanzaste el límite gratis ($limit). Mira $remaining video(s) opcional(es) para desbloquearlo gratis para siempre.';
  }

  @override
  String get adPolicyNotice =>
      '100% opcional: cada video guarda tu progreso al instante (0/3 → 3/3) y nunca caduca.';

  @override
  String get adRoutingLabel => 'Enrutamiento de Anuncios';

  @override
  String get perkUnlimitedSavesTitle => 'Guardados y Colección Ilimitados';

  @override
  String get perkUnlimitedSavesDesc =>
      'Guarda autos, armas, spawns y trucos sin límite (gratis: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Pines Personales Ilimitados';

  @override
  String get perkUnlimitedPinsDesc =>
      'Coloca pines de colores ilimitados en el mapa (gratis: 3)';

  @override
  String get perkShareCardsTitle => 'Tarjetas Holográficas';

  @override
  String get perkShareCardsDesc =>
      'Desbloquea acabados Ocean Neon y Sunset Gold';

  @override
  String get perkMapFiltersTitle => 'Filtros Pro y Envío de Spawns';

  @override
  String get perkMapFiltersDesc =>
      'Oculta hallados, filtros avanzados y sube tus spawns';

  @override
  String get loadingAd => 'Cargando video…';

  @override
  String get adUnavailable =>
      'No hay video disponible ahora. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String videoProgressSaved(int watched, int required) {
    return '¡Progreso guardado! $watched/$required videos vistos.';
  }

  @override
  String get perkUnlockedToast => '¡Función desbloqueada para siempre!';

  @override
  String get mapFilters => 'FILTROS DEL MAPA';

  @override
  String get showAll => 'Mostrar todo';

  @override
  String get hideAll => 'Ocultar todo';

  @override
  String get longPressToPin => 'Mantén pulsado para pin';

  @override
  String get shareCard => 'TARJETA';

  @override
  String get copyAndShare => 'COPIAR Y COMPARTIR';

  @override
  String get spoilerShield => 'ESCUDO SPOILER';

  @override
  String get tapToReveal => 'Toca para revelar';

  @override
  String get gotIt => 'ENTENDIDO';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'GUARDAR';

  @override
  String get rateTitle => '¿Disfrutas VI6?';

  @override
  String get rateBody =>
      '¡Tu reseña de 5 estrellas ayuda a otros jugadores de Leonida!';

  @override
  String get rateNow => 'Calificar 5 estrellas';

  @override
  String get rateLater => 'Más tarde';

  @override
  String get rateMenuLabel => 'Calificar VI6';
}
