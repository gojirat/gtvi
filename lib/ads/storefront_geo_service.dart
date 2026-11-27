import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'ad_config.dart';

enum AdNetwork {
  admob('Google AdMob'),
  yandex('Yandex Mobile Ads');

  const AdNetwork(this.displayName);
  final String displayName;
}

class StorefrontGeo {
  const StorefrontGeo({
    required this.countryCode,
    required this.source,
    required this.waterfall,
  });

  /// Normalized ISO 3166-1 alpha-2 country code (e.g. 'US', 'RU', 'BR', 'SA', 'ID').
  final String countryCode;

  /// Resolution source: 'storekit2' | 'storekit1' | 'sim' | 'network' | 'locale'.
  final String source;

  /// Ordered sequential fallback chain for this territory.
  final List<AdNetwork> waterfall;

  AdNetwork get primary => waterfall.first;
  AdNetwork get fallback => waterfall.last;

  String get routeSummary =>
      '${waterfall.map((n) => n == AdNetwork.yandex ? 'Yandex' : 'AdMob').join(' → ')} ($countryCode • $source)';
}

/// Resolves user territory via iOS StoreKit (`Storefront.current` / SK1) or Android SIM/Locale,
/// computes the sequential ad waterfall (`Yandex → AdMob` vs `AdMob → Yandex`),
/// and bridges native App Store (`6840161693`) & Google Play (`gtvi.guide`) review prompts.
class StorefrontGeoService {
  StorefrontGeoService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('gtvi.guide/storefront_geo');

  final MethodChannel _channel;

  static const Map<String, String> _alpha3ToAlpha2 = {
    'RUS': 'RU',
    'BLR': 'BY',
    'KAZ': 'KZ',
    'UZB': 'UZ',
    'KGZ': 'KG',
    'TJK': 'TJ',
    'TKM': 'TM',
    'ARM': 'AM',
    'AZE': 'AZ',
    'MDA': 'MD',
    'IRN': 'IR',
    'USA': 'US',
    'GBR': 'GB',
    'BRA': 'BR',
    'MEX': 'MX',
    'ARG': 'AR',
    'COL': 'CO',
    'SAU': 'SA',
    'ARE': 'AE',
    'EGY': 'EG',
    'TUR': 'TR',
    'IDN': 'ID',
    'MYS': 'MY',
    'VNM': 'VN',
    'THA': 'TH',
    'PHL': 'PH',
    'IND': 'IN',
    'DEU': 'DE',
    'FRA': 'FR',
    'ESP': 'ES',
    'ITA': 'IT',
    'POL': 'PL',
    'JPN': 'JP',
    'KOR': 'KR',
    'CHN': 'CN',
  };

  /// Territories where Yandex Mobile Ads runs FIRST (with AdMob as sequential fallback).
  static const Set<String> yandexPrimaryCountries = {
    'RU', 'BY', 'KZ', 'UZ', 'KG', 'TJ', 'TM', 'AM', 'AZ', 'MD', 'IR',
  };

  static String normalizeCountryCode(String? raw) {
    final clean = (raw ?? '').trim().toUpperCase();
    if (clean.length == 3) {
      return _alpha3ToAlpha2[clean] ?? clean.substring(0, 2);
    }
    if (clean.length == 2) return clean;
    return 'US';
  }

  static List<AdNetwork> waterfallForCountry(String rawCountryCode) {
    final cc = normalizeCountryCode(rawCountryCode);
    if (yandexPrimaryCountries.contains(cc)) {
      return const [AdNetwork.yandex, AdNetwork.admob];
    }
    return const [AdNetwork.admob, AdNetwork.yandex];
  }

  Future<StorefrontGeo> resolve() async {
    try {
      final map = await _channel.invokeMapMethod<String, dynamic>('getStorefrontGeo');
      final raw = map?['countryCode'] as String?;
      final source = (map?['source'] as String?) ?? 'native';
      if (raw != null && raw.trim().isNotEmpty) {
        final cc = normalizeCountryCode(raw);
        return StorefrontGeo(
          countryCode: cc,
          source: source,
          waterfall: waterfallForCountry(cc),
        );
      }
    } on MissingPluginException {
      // Desktop / Web / Test runner — fall through to system locale.
    } catch (_) {}

    final localeCc = normalizeCountryCode(
      ui.PlatformDispatcher.instance.locale.countryCode ?? 'US',
    );
    return StorefrontGeo(
      countryCode: localeCc,
      source: 'locale',
      waterfall: waterfallForCountry(localeCc),
    );
  }

  /// Triggers native iOS StoreKit review prompt or opens the App Store (`6840161693`) / Play Store (`gtvi.guide`) review page.
  Future<bool> openStoreReview({bool preferDirectPage = true}) async {
    try {
      if (preferDirectPage) {
        final opened = await _channel.invokeMethod<bool>(
          'openStoreReviewPage',
          const {'iosAppId': AdConfig.iosAppStoreId},
        );
        return opened ?? false;
      }
      final requested = await _channel.invokeMethod<bool>('requestNativeReview');
      return requested ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }
}
