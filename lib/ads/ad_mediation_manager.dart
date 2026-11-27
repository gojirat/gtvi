import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:google_mobile_ads/google_mobile_ads.dart' as admob;
import 'package:yandex_mobileads/mobile_ads.dart' as yandex;
import 'ad_config.dart';
import 'storefront_geo_service.dart';

class AdAttemptResult {
  const AdAttemptResult({
    required this.network,
    required this.rewardEarned,
    this.error,
  });

  final AdNetwork network;
  final bool rewardEarned;
  final String? error;

  bool get succeeded => error == null;
}

class MediationOutcome {
  const MediationOutcome({
    required this.rewardEarned,
    required this.geo,
    required this.attempts,
    this.filledBy,
  });

  final bool rewardEarned;
  final StorefrontGeo geo;
  final List<AdAttemptResult> attempts;
  final AdNetwork? filledBy;

  bool get fellBack => attempts.length > 1 && filledBy != null;
}

abstract class AdNetworkAdapter {
  AdNetwork get network;
  Future<void> initialize();
  Future<AdAttemptResult> showRewarded({required Duration timeout});
  Future<AdAttemptResult> showInterstitial({required Duration timeout});
}

/// Live Google AdMob adapter (google_mobile_ads 9.2.0).
class AdMobAdapter implements AdNetworkAdapter {
  bool _initialized = false;

  @override
  AdNetwork get network => AdNetwork.admob;

  bool get _isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  @override
  Future<void> initialize() async {
    if (!_isMobile || _initialized) return;
    await admob.MobileAds.instance.initialize();
    _initialized = true;
  }

  @override
  Future<AdAttemptResult> showRewarded({required Duration timeout}) async {
    if (!_isMobile) {
      return const AdAttemptResult(
        network: AdNetwork.admob,
        rewardEarned: false,
        error: 'AdMob SDK requires Android/iOS',
      );
    }
    await initialize();

    final loadCompleter = Completer<admob.RewardedAd?>();
    String? loadError;

    await admob.RewardedAd.load(
      adUnitId: AdConfig.admobRewardedUnitId,
      request: const admob.AdRequest(),
      rewardedAdLoadCallback: admob.RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (!loadCompleter.isCompleted) loadCompleter.complete(ad);
        },
        onAdFailedToLoad: (err) {
          loadError = '${err.code}: ${err.message}';
          if (!loadCompleter.isCompleted) loadCompleter.complete(null);
        },
      ),
    );

    final ad = await loadCompleter.future.timeout(
      timeout,
      onTimeout: () {
        loadError = 'AdMob rewarded load timed out';
        return null;
      },
    );

    if (ad == null) {
      return AdAttemptResult(
        network: AdNetwork.admob,
        rewardEarned: false,
        error: loadError ?? 'AdMob no fill',
      );
    }

    final dismissCompleter = Completer<void>();
    var earned = false;
    String? showError;

    ad.fullScreenContentCallback = admob.FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
      },
      onAdFailedToShowFullScreenContent: (a, err) {
        showError = err.message;
        a.dispose();
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
      },
    );

    await ad.show(
      onUserEarnedReward: (_, _) {
        earned = true;
      },
    );
    await dismissCompleter.future;

    return AdAttemptResult(
      network: AdNetwork.admob,
      rewardEarned: earned,
      error: showError,
    );
  }

  @override
  Future<AdAttemptResult> showInterstitial({required Duration timeout}) async {
    if (!_isMobile) {
      return const AdAttemptResult(
        network: AdNetwork.admob,
        rewardEarned: false,
        error: 'AdMob SDK requires Android/iOS',
      );
    }
    await initialize();

    final loadCompleter = Completer<admob.InterstitialAd?>();
    String? loadError;

    await admob.InterstitialAd.load(
      adUnitId: AdConfig.admobInterstitialUnitId,
      request: const admob.AdRequest(),
      adLoadCallback: admob.InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          if (!loadCompleter.isCompleted) loadCompleter.complete(ad);
        },
        onAdFailedToLoad: (err) {
          loadError = '${err.code}: ${err.message}';
          if (!loadCompleter.isCompleted) loadCompleter.complete(null);
        },
      ),
    );

    final ad = await loadCompleter.future.timeout(
      timeout,
      onTimeout: () {
        loadError = 'AdMob interstitial load timed out';
        return null;
      },
    );

    if (ad == null) {
      return AdAttemptResult(
        network: AdNetwork.admob,
        rewardEarned: false,
        error: loadError ?? 'AdMob no fill',
      );
    }

    final dismissCompleter = Completer<void>();
    String? showError;

    ad.fullScreenContentCallback = admob.FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
      },
      onAdFailedToShowFullScreenContent: (a, err) {
        showError = err.message;
        a.dispose();
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
      },
    );

    await ad.show();
    await dismissCompleter.future;

    return AdAttemptResult(
      network: AdNetwork.admob,
      rewardEarned: false,
      error: showError,
    );
  }
}

/// Live Yandex Mobile Ads adapter (yandex_mobileads 8.7.0).
class YandexAdsAdapter implements AdNetworkAdapter {
  bool _initialized = false;

  @override
  AdNetwork get network => AdNetwork.yandex;

  bool get _isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  @override
  Future<void> initialize() async {
    if (!_isMobile || _initialized) return;
    await yandex.YandexAds.initialize();
    _initialized = true;
  }

  @override
  Future<AdAttemptResult> showRewarded({required Duration timeout}) async {
    if (!_isMobile) {
      return const AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: false,
        error: 'Yandex Mobile Ads SDK requires Android/iOS',
      );
    }
    await initialize();

    try {
      final loader = yandex.RewardedAdLoader();
      final ad = await loader
          .loadAd(adRequest: yandex.AdRequest(adUnitId: AdConfig.yandexRewardedUnitId))
          .timeout(timeout);

      var earned = false;
      String? showError;

      await ad.setAdEventListener(
        eventListener: yandex.RewardedAdEventListener(
          onRewarded: (_) => earned = true,
          onAdFailedToShow: (err) => showError = err.description,
        ),
      );

      await ad.show();
      final reward = await ad.waitForDismiss();
      if (reward != null) earned = true;
      await ad.destroy();

      return AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: earned,
        error: showError,
      );
    } catch (e) {
      return AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: false,
        error: e.toString(),
      );
    }
  }

  @override
  Future<AdAttemptResult> showInterstitial({required Duration timeout}) async {
    if (!_isMobile) {
      return const AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: false,
        error: 'Yandex Mobile Ads SDK requires Android/iOS',
      );
    }
    await initialize();

    try {
      final loader = yandex.InterstitialAdLoader();
      final ad = await loader
          .loadAd(
            adRequest: yandex.AdRequest(adUnitId: AdConfig.yandexInterstitialUnitId),
          )
          .timeout(timeout);

      String? showError;
      await ad.setAdEventListener(
        eventListener: yandex.InterstitialAdEventListener(
          onAdFailedToShow: (err) => showError = err.description,
        ),
      );

      await ad.show();
      await ad.waitForDismiss();
      await ad.destroy();

      return AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: false,
        error: showError,
      );
    } catch (e) {
      return AdAttemptResult(
        network: AdNetwork.yandex,
        rewardEarned: false,
        error: e.toString(),
      );
    }
  }
}

/// Orchestrates StoreKit Geo-Routing + Sequential Fallback across AdMob & Yandex Mobile Ads.
class AdMediationManager {
  AdMediationManager({
    StorefrontGeoService? geoService,
    Map<AdNetwork, AdNetworkAdapter>? adapters,
    this.loadTimeout = const Duration(seconds: 10),
    this.allowDebugSimulatedFallback = true,
  })  : _geoService = geoService ?? StorefrontGeoService(),
        _adapters = adapters ??
            {
              AdNetwork.admob: AdMobAdapter(),
              AdNetwork.yandex: YandexAdsAdapter(),
            };

  final StorefrontGeoService _geoService;
  final Map<AdNetwork, AdNetworkAdapter> _adapters;
  final Duration loadTimeout;

  StorefrontGeoService get geoService => _geoService;

  /// When running on desktop/web in debug mode where native mobile ad SDKs are unavailable,
  /// allows testing the 3-video unlock UI flow cleanly after both adapters report unsupported.
  final bool allowDebugSimulatedFallback;

  StorefrontGeo? _cachedGeo;
  MediationOutcome? _lastOutcome;

  StorefrontGeo? get currentGeo => _cachedGeo;
  MediationOutcome? get lastOutcome => _lastOutcome;

  Future<StorefrontGeo> initialize() async {
    _cachedGeo = await _geoService.resolve();
    // Pre-warm both SDKs in order (primary first, fallback second) without blocking UI.
    for (final net in _cachedGeo!.waterfall) {
      try {
        await _adapters[net]?.initialize();
      } catch (_) {}
    }
    return _cachedGeo!;
  }

  /// Runs StoreKit Geo-Routed sequential waterfall for Rewarded Video:
  /// - Yandex-primary geos (RU/BY/KZ/CIS/IR): Yandex -> fallback AdMob
  /// - All other geos (US/LATAM/MENA/SEA/EU): AdMob -> fallback Yandex
  Future<MediationOutcome> showRewardedVideo() async {
    final geo = _cachedGeo ?? await _geoService.resolve();
    _cachedGeo = geo;
    final attempts = <AdAttemptResult>[];

    for (final net in geo.waterfall) {
      final adapter = _adapters[net];
      if (adapter == null) continue;
      final res = await adapter.showRewarded(timeout: loadTimeout);
      attempts.add(res);
      if (res.succeeded) {
        final outcome = MediationOutcome(
          rewardEarned: res.rewardEarned,
          geo: geo,
          attempts: attempts,
          filledBy: net,
        );
        _lastOutcome = outcome;
        return outcome;
      }
      // Otherwise: sequential fallback continues to the next network in geo.waterfall!
    }

    // In desktop/web debug preview only (never on Android/iOS release), simulate a watched video
    // so developers can verify the 0/3 -> 3/3 flow on macOS/Chrome.
    final isDesktopOrWeb = kIsWeb || (!Platform.isAndroid && !Platform.isIOS);
    if (kDebugMode && allowDebugSimulatedFallback && isDesktopOrWeb) {
      final outcome = MediationOutcome(
        rewardEarned: true,
        geo: geo,
        attempts: attempts,
        filledBy: geo.primary,
      );
      _lastOutcome = outcome;
      return outcome;
    }

    final outcome = MediationOutcome(
      rewardEarned: false,
      geo: geo,
      attempts: attempts,
    );
    _lastOutcome = outcome;
    return outcome;
  }

  /// Runs StoreKit Geo-Routed sequential waterfall for Interstitial Ads.
  Future<MediationOutcome> showInterstitial() async {
    final geo = _cachedGeo ?? await _geoService.resolve();
    _cachedGeo = geo;
    final attempts = <AdAttemptResult>[];

    for (final net in geo.waterfall) {
      final adapter = _adapters[net];
      if (adapter == null) continue;
      final res = await adapter.showInterstitial(timeout: loadTimeout);
      attempts.add(res);
      if (res.succeeded) {
        final outcome = MediationOutcome(
          rewardEarned: false,
          geo: geo,
          attempts: attempts,
          filledBy: net,
        );
        _lastOutcome = outcome;
        return outcome;
      }
    }

    final outcome = MediationOutcome(
      rewardEarned: false,
      geo: geo,
      attempts: attempts,
    );
    _lastOutcome = outcome;
    return outcome;
  }
}
