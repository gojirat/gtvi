import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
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
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tl'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'VI6: GTA 6 Cheats Map & Guide'**
  String get appName;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// No description provided for @tabCheats.
  ///
  /// In en, this message translates to:
  /// **'Cheats'**
  String get tabCheats;

  /// No description provided for @tabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get tabSaved;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @leonidaGuide.
  ///
  /// In en, this message translates to:
  /// **'LEONIDA GUIDE'**
  String get leonidaGuide;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search vehicles, guns, cheats, spawns, regions…'**
  String get searchPlaceholder;

  /// No description provided for @exploreLeonida.
  ///
  /// In en, this message translates to:
  /// **'Explore Leonida'**
  String get exploreLeonida;

  /// No description provided for @exploreLeonidaSub.
  ///
  /// In en, this message translates to:
  /// **'Tap any region to jump straight onto the interactive map'**
  String get exploreLeonidaSub;

  /// No description provided for @openMap.
  ///
  /// In en, this message translates to:
  /// **'Open Map'**
  String get openMap;

  /// No description provided for @catalogue.
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get catalogue;

  /// No description provided for @catalogueSub.
  ///
  /// In en, this message translates to:
  /// **'14 categories • Complete Leonida companion'**
  String get catalogueSub;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collected;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @myPins.
  ///
  /// In en, this message translates to:
  /// **'My Pins'**
  String get myPins;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @cheatCodes.
  ///
  /// In en, this message translates to:
  /// **'CHEAT CODES'**
  String get cheatCodes;

  /// No description provided for @searchCheatsHint.
  ///
  /// In en, this message translates to:
  /// **'Search cheats (invincibility, wanted, car…)'**
  String get searchCheatsHint;

  /// No description provided for @trophyFootnote.
  ///
  /// In en, this message translates to:
  /// **'Cheats never save, and they switch trophies off for the session.'**
  String get trophyFootnote;

  /// No description provided for @howCheatsWork.
  ///
  /// In en, this message translates to:
  /// **'HOW CHEATS WORK'**
  String get howCheatsWork;

  /// No description provided for @copySequence.
  ///
  /// In en, this message translates to:
  /// **'Copy sequence'**
  String get copySequence;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @myStuff.
  ///
  /// In en, this message translates to:
  /// **'MY STUFF'**
  String get myStuff;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @profileAndSettings.
  ///
  /// In en, this message translates to:
  /// **'PROFILE & SETTINGS'**
  String get profileAndSettings;

  /// No description provided for @gameSetup.
  ///
  /// In en, this message translates to:
  /// **'Game Setup'**
  String get gameSetup;

  /// No description provided for @consoleController.
  ///
  /// In en, this message translates to:
  /// **'Console Controller'**
  String get consoleController;

  /// No description provided for @editionOwned.
  ///
  /// In en, this message translates to:
  /// **'Edition Owned'**
  String get editionOwned;

  /// No description provided for @protagonistPref.
  ///
  /// In en, this message translates to:
  /// **'Protagonist Preference'**
  String get protagonistPref;

  /// No description provided for @storyProgress.
  ///
  /// In en, this message translates to:
  /// **'Story Progress'**
  String get storyProgress;

  /// No description provided for @alwaysRevealSpoilers.
  ///
  /// In en, this message translates to:
  /// **'Always reveal spoilers'**
  String get alwaysRevealSpoilers;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @communitySpawns.
  ///
  /// In en, this message translates to:
  /// **'Community & Map Spawns'**
  String get communitySpawns;

  /// No description provided for @submitSpawn.
  ///
  /// In en, this message translates to:
  /// **'Submit a Spawn Location'**
  String get submitSpawn;

  /// No description provided for @mySubmissions.
  ///
  /// In en, this message translates to:
  /// **'My Submissions'**
  String get mySubmissions;

  /// No description provided for @appAndData.
  ///
  /// In en, this message translates to:
  /// **'App & Data'**
  String get appAndData;

  /// No description provided for @replayTour.
  ///
  /// In en, this message translates to:
  /// **'Replay Welcome Tour'**
  String get replayTour;

  /// No description provided for @resetLocalData.
  ///
  /// In en, this message translates to:
  /// **'Reset Local Progress'**
  String get resetLocalData;

  /// No description provided for @skipIntro.
  ///
  /// In en, this message translates to:
  /// **'Skip intro'**
  String get skipIntro;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueLabel;

  /// No description provided for @startExploring.
  ///
  /// In en, this message translates to:
  /// **'START EXPLORING'**
  String get startExploring;

  /// No description provided for @onboardingHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'EVERYTHING IN LEONIDA'**
  String get onboardingHeroTitle;

  /// No description provided for @onboardingHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Spawns, collectibles, cheats and every car and gun — in one app. Unlock bonus perks for free with rewarded videos.'**
  String get onboardingHeroBody;

  /// No description provided for @onboardingMapTitle.
  ///
  /// In en, this message translates to:
  /// **'SPAWNS, FILTERS & YOUR OWN PINS'**
  String get onboardingMapTitle;

  /// No description provided for @onboardingMapBody.
  ///
  /// In en, this message translates to:
  /// **'Zoom across Leonida from Mount Kalaga to the Leonida Keys. Drop custom pins and filter spawns effortlessly.'**
  String get onboardingMapBody;

  /// No description provided for @onboardingCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'COLLECT & TRACK EVERYTHING'**
  String get onboardingCollectTitle;

  /// No description provided for @onboardingCollectBody.
  ///
  /// In en, this message translates to:
  /// **'Bookmark cheats, track vehicles and wildlife, generate foil share cards, and stay spoiler-safe.'**
  String get onboardingCollectBody;

  /// No description provided for @pickYourConsole.
  ///
  /// In en, this message translates to:
  /// **'PICK YOUR CONSOLE'**
  String get pickYourConsole;

  /// No description provided for @yourEdition.
  ///
  /// In en, this message translates to:
  /// **'YOUR EDITION'**
  String get yourEdition;

  /// No description provided for @rewardedUnlocksTitle.
  ///
  /// In en, this message translates to:
  /// **'FREE FEATURE UNLOCKS'**
  String get rewardedUnlocksTitle;

  /// No description provided for @rewardedUnlocksSub.
  ///
  /// In en, this message translates to:
  /// **'No IAP required — watch 3 optional short videos to unlock any perk permanently'**
  String get rewardedUnlocksSub;

  /// No description provided for @watchVideoProgress.
  ///
  /// In en, this message translates to:
  /// **'Watch video ({watched}/{required})'**
  String watchVideoProgress(int watched, int required);

  /// No description provided for @unlockedPermanently.
  ///
  /// In en, this message translates to:
  /// **'Unlocked Permanently'**
  String get unlockedPermanently;

  /// No description provided for @freeLimitReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'Free Limit Reached'**
  String get freeLimitReachedTitle;

  /// No description provided for @freeLimitReachedBody.
  ///
  /// In en, this message translates to:
  /// **'You reached the free limit ({limit}). Watch {remaining} optional short video(s) to unlock this feature permanently — no purchase needed.'**
  String freeLimitReachedBody(int limit, int remaining);

  /// No description provided for @adPolicyNotice.
  ///
  /// In en, this message translates to:
  /// **'100% optional: each video saves your progress immediately (0/3 → 3/3) and never expires.'**
  String get adPolicyNotice;

  /// No description provided for @adRoutingLabel.
  ///
  /// In en, this message translates to:
  /// **'Ad Network Routing'**
  String get adRoutingLabel;

  /// No description provided for @perkUnlimitedSavesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Bookmarks & Collection'**
  String get perkUnlimitedSavesTitle;

  /// No description provided for @perkUnlimitedSavesDesc.
  ///
  /// In en, this message translates to:
  /// **'Save unlimited vehicles, weapons, spawns & cheats (free limit: 5)'**
  String get perkUnlimitedSavesDesc;

  /// No description provided for @perkUnlimitedPinsTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Personal Map Pins'**
  String get perkUnlimitedPinsTitle;

  /// No description provided for @perkUnlimitedPinsDesc.
  ///
  /// In en, this message translates to:
  /// **'Drop unlimited custom color-coded pins across Leonida (free limit: 3)'**
  String get perkUnlimitedPinsDesc;

  /// No description provided for @perkShareCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Foil Share Card Finishes'**
  String get perkShareCardsTitle;

  /// No description provided for @perkShareCardsDesc.
  ///
  /// In en, this message translates to:
  /// **'Unlock Ocean Neon & Sunset Gold holographic share cards'**
  String get perkShareCardsDesc;

  /// No description provided for @perkMapFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro Map Layers & Spawn Submissions'**
  String get perkMapFiltersTitle;

  /// No description provided for @perkMapFiltersDesc.
  ///
  /// In en, this message translates to:
  /// **'Hide found spawns, use advanced map filters & add custom spawns'**
  String get perkMapFiltersDesc;

  /// No description provided for @loadingAd.
  ///
  /// In en, this message translates to:
  /// **'Loading video ad…'**
  String get loadingAd;

  /// No description provided for @adUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No video ad available right now. Please check your connection and try again.'**
  String get adUnavailable;

  /// No description provided for @videoProgressSaved.
  ///
  /// In en, this message translates to:
  /// **'Progress saved! {watched}/{required} videos watched.'**
  String videoProgressSaved(int watched, int required);

  /// No description provided for @perkUnlockedToast.
  ///
  /// In en, this message translates to:
  /// **'Feature unlocked permanently!'**
  String get perkUnlockedToast;

  /// No description provided for @mapFilters.
  ///
  /// In en, this message translates to:
  /// **'MAP FILTERS'**
  String get mapFilters;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show All'**
  String get showAll;

  /// No description provided for @hideAll.
  ///
  /// In en, this message translates to:
  /// **'Hide All'**
  String get hideAll;

  /// No description provided for @longPressToPin.
  ///
  /// In en, this message translates to:
  /// **'Long-press to pin'**
  String get longPressToPin;

  /// No description provided for @shareCard.
  ///
  /// In en, this message translates to:
  /// **'SHARE CARD'**
  String get shareCard;

  /// No description provided for @copyAndShare.
  ///
  /// In en, this message translates to:
  /// **'COPY & SHARE CARD'**
  String get copyAndShare;

  /// No description provided for @spoilerShield.
  ///
  /// In en, this message translates to:
  /// **'SPOILER SHIELD'**
  String get spoilerShield;

  /// No description provided for @tapToReveal.
  ///
  /// In en, this message translates to:
  /// **'Tap to reveal what happens'**
  String get tapToReveal;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'GOT IT'**
  String get gotIt;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying VI6?'**
  String get rateTitle;

  /// No description provided for @rateBody.
  ///
  /// In en, this message translates to:
  /// **'Your 5-star review helps fellow Leonida players discover free cheats & map updates!'**
  String get rateBody;

  /// No description provided for @rateNow.
  ///
  /// In en, this message translates to:
  /// **'Rate 5 Stars'**
  String get rateNow;

  /// No description provided for @rateLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get rateLater;

  /// No description provided for @rateMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Rate VI6'**
  String get rateMenuLabel;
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
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'pl',
    'pt',
    'ru',
    'th',
    'tl',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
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
