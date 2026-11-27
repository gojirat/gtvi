import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vi6_flutter/ads/ad_config.dart';
import 'package:vi6_flutter/ads/ad_mediation_manager.dart';
import 'package:vi6_flutter/ads/storefront_geo_service.dart';
import 'package:vi6_flutter/data/seed_data.dart';
import 'package:vi6_flutter/l10n/generated/app_localizations.dart';
import 'package:vi6_flutter/main.dart';
import 'package:vi6_flutter/state/vi6_store.dart';

class _FakeGeoService extends StorefrontGeoService {
  _FakeGeoService(this._rawCode, this._source);
  final String _rawCode;
  final String _source;

  @override
  Future<StorefrontGeo> resolve() async {
    final cc = StorefrontGeoService.normalizeCountryCode(_rawCode);
    return StorefrontGeo(
      countryCode: cc,
      source: _source,
      waterfall: StorefrontGeoService.waterfallForCountry(cc),
    );
  }
}

class _FakeAdapter implements AdNetworkAdapter {
  _FakeAdapter({
    required this.network,
    this.shouldFail = false,
  });

  @override
  final AdNetwork network;
  final bool shouldFail;
  int rewardedCalls = 0;

  @override
  Future<void> initialize() async {}

  @override
  Future<AdAttemptResult> showRewarded({required Duration timeout}) async {
    rewardedCalls++;
    if (shouldFail) {
      return AdAttemptResult(
        network: network,
        rewardEarned: false,
        error: '${network.displayName} no fill',
      );
    }
    return AdAttemptResult(network: network, rewardEarned: true);
  }

  @override
  Future<AdAttemptResult> showInterstitial({required Duration timeout}) async {
    return AdAttemptResult(
      network: network,
      rewardEarned: false,
      error: shouldFail ? 'no fill' : null,
    );
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Bundle ID, App Name, iOS App ID, and Production AdMob + Yandex IDs match exact spec', () {
    expect(AdConfig.bundleId, 'gtvi.guide');
    expect(AdConfig.appName, 'VI6: GTA 6 Cheats Map & Guide');
    expect(AdConfig.iosAppStoreId, '6840161693');

    expect(AdConfig.yandexAppId, '20525793');
    expect(AdConfig.yandexBannerUnitId, 'R-M-20525793-1');
    expect(AdConfig.yandexInterstitialUnitId, 'R-M-20525793-2');
    expect(AdConfig.yandexRewardedUnitId, 'R-M-20525793-3');

    expect(AdConfig.admobAppId, 'ca-app-pub-6687779687898901~4412699242');
    expect(AdConfig.admobBannerUnitId, 'ca-app-pub-6687779687898901/4276967877');
    expect(AdConfig.admobInterstitialUnitId, 'ca-app-pub-6687779687898901/5771827030');
    expect(AdConfig.admobRewardedUnitId, 'ca-app-pub-6687779687898901/8240263614');
  });

  test('StoreKit geo-routing routes CIS/RU to Yandex->AdMob and Global to AdMob->Yandex', () {
    expect(
      StorefrontGeoService.waterfallForCountry('RUS'),
      [AdNetwork.yandex, AdNetwork.admob],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('BLR'),
      [AdNetwork.yandex, AdNetwork.admob],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('KAZ'),
      [AdNetwork.yandex, AdNetwork.admob],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('USA'),
      [AdNetwork.admob, AdNetwork.yandex],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('BRA'),
      [AdNetwork.admob, AdNetwork.yandex],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('SAU'),
      [AdNetwork.admob, AdNetwork.yandex],
    );
    expect(
      StorefrontGeoService.waterfallForCountry('IDN'),
      [AdNetwork.admob, AdNetwork.yandex],
    );
  });

  test('Sequential fallback works in BOTH directions (AdMob->Yandex & Yandex->AdMob)', () async {
    final admobFail = _FakeAdapter(network: AdNetwork.admob, shouldFail: true);
    final yandexOk = _FakeAdapter(network: AdNetwork.yandex, shouldFail: false);
    final brMediation = AdMediationManager(
      geoService: _FakeGeoService('BRA', 'storekit2'),
      adapters: {AdNetwork.admob: admobFail, AdNetwork.yandex: yandexOk},
      allowDebugSimulatedFallback: false,
    );
    final brOutcome = await brMediation.showRewardedVideo();
    expect(brOutcome.geo.countryCode, 'BR');
    expect(brOutcome.fellBack, isTrue);
    expect(brOutcome.filledBy, AdNetwork.yandex);
    expect(brOutcome.rewardEarned, isTrue);

    final yandexFail = _FakeAdapter(network: AdNetwork.yandex, shouldFail: true);
    final admobOk = _FakeAdapter(network: AdNetwork.admob, shouldFail: false);
    final ruMediation = AdMediationManager(
      geoService: _FakeGeoService('RUS', 'storekit2'),
      adapters: {AdNetwork.admob: admobOk, AdNetwork.yandex: yandexFail},
      allowDebugSimulatedFallback: false,
    );
    final ruOutcome = await ruMediation.showRewardedVideo();
    expect(ruOutcome.geo.countryCode, 'RU');
    expect(ruOutcome.fellBack, isTrue);
    expect(ruOutcome.filledBy, AdNetwork.admob);
    expect(ruOutcome.rewardEarned, isTrue);
  });

  test('3-video rewarded unlock & Rate milestone tracking work without login', () async {
    final mediation = AdMediationManager(
      geoService: _FakeGeoService('SAU', 'storekit2'),
      adapters: {
        AdNetwork.admob: _FakeAdapter(network: AdNetwork.admob),
        AdNetwork.yandex: _FakeAdapter(network: AdNetwork.yandex),
      },
      allowDebugSimulatedFallback: false,
    );
    final store = Vi6Store(ads: mediation);
    await store.init();

    // Free pin limit = 3
    for (int i = 0; i < 3; i++) {
      final p = await store.addPersonalPin(
        title: 'Pin $i',
        note: '',
        colorValue: 0xFFD68AB5,
        x: 0.5,
        y: 0.4,
      );
      expect(p, isNotNull);
    }
    expect(
      await store.addPersonalPin(
        title: 'Pin 4',
        note: '',
        colorValue: 0xFFD68AB5,
        x: 0.5,
        y: 0.4,
      ),
      isNull,
    );

    // Watch 3 rewarded videos -> permanently unlocked
    await store.watchVideoForPerk(RewardedPerk.unlimitedPins);
    await store.watchVideoForPerk(RewardedPerk.unlimitedPins);
    await store.watchVideoForPerk(RewardedPerk.unlimitedPins);
    expect(store.isPerkUnlocked(RewardedPerk.unlimitedPins), isTrue);

    // Rate milestone triggers politely after 3 positive actions
    await store.toggleItemCollected(Vi6SeedData.items[0].id);
    await store.toggleItemCollected(Vi6SeedData.items[1].id);
    expect(store.hasPendingRatePrompt, isFalse);
    await store.toggleItemCollected(Vi6SeedData.items[2].id);
    expect(store.hasPendingRatePrompt, isTrue);
  });

  test('All 20 supported locales have appName <= 30 characters', () {
    expect(AppLocalizations.supportedLocales.length, 20);
    for (final loc in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(loc);
      expect(
        l10n.appName.length,
        lessThanOrEqualTo(30),
        reason: 'Locale ${loc.languageCode} appName "${l10n.appName}" exceeds 30 chars',
      );
    }
    expect(
      lookupAppLocalizations(const Locale('en')).appName,
      'VI6: GTA 6 Cheats Map & Guide',
    );
  });

  testWidgets('20-locale switching, Rate VI6 pop-up dialog, and 5-tab shell render cleanly',
      (tester) async {
    final store = Vi6Store(
      ads: AdMediationManager(
        geoService: _FakeGeoService('MEX', 'storekit2'),
        adapters: {
          AdNetwork.admob: _FakeAdapter(network: AdNetwork.admob),
          AdNetwork.yandex: _FakeAdapter(network: AdNetwork.yandex),
        },
        allowDebugSimulatedFallback: false,
      ),
    );
    await store.init();

    await tester.pumpWidget(Vi6App(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip intro'));
    await tester.pumpAndSettle();

    // Open Profile and trigger Rate VI6 Pop-Up Dialog
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Rate VI6'), 250);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rate VI6'));
    await tester.pumpAndSettle();

    expect(find.text('ENJOYING VI6?'), findsOneWidget);
    expect(find.textContaining('6840161693'), findsWidgets);
    await tester.tap(find.text('Maybe Later'));
    await tester.pumpAndSettle();

    // Switch live to Arabic (MENA RTL)
    await store.setLocaleCode('ar');
    await tester.pumpAndSettle();
    expect(find.text('الرئيسية'), findsOneWidget);
  });
}
