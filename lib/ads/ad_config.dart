/// Production configuration for App Identity, Store Review, Google AdMob, and Yandex Mobile Ads.
abstract final class AdConfig {
  static const String bundleId = 'gtvi.guide';
  static const String appName = 'VI6: GTA 6 Cheats Map & Guide';
  static const String iosAppStoreId = '6840161693';

  // ==================== YANDEX MOBILE ADS ====================
  static const String yandexAppId = '20525793';

  static String get yandexBannerUnitId => const String.fromEnvironment(
        'YANDEX_BANNER_ID',
        defaultValue: 'R-M-20525793-1',
      );

  static String get yandexInterstitialUnitId => const String.fromEnvironment(
        'YANDEX_INTERSTITIAL_ID',
        defaultValue: 'R-M-20525793-2',
      );

  static String get yandexRewardedUnitId => const String.fromEnvironment(
        'YANDEX_REWARDED_ID',
        defaultValue: 'R-M-20525793-3',
      );

  // ==================== GOOGLE ADMOB ====================
  static const String admobAppId = 'ca-app-pub-6687779687898901~4412699242';

  static String get admobBannerUnitId => const String.fromEnvironment(
        'ADMOB_BANNER_ID',
        defaultValue: 'ca-app-pub-6687779687898901/4276967877',
      );

  static String get admobInterstitialUnitId => const String.fromEnvironment(
        'ADMOB_INTERSTITIAL_ID',
        defaultValue: 'ca-app-pub-6687779687898901/5771827030',
      );

  static String get admobRewardedUnitId => const String.fromEnvironment(
        'ADMOB_REWARDED_ID',
        defaultValue: 'ca-app-pub-6687779687898901/8240263614',
      );

  /// Number of optional rewarded videos required to permanently unlock a perk.
  static const int videosRequiredPerUnlock = 3;
}
