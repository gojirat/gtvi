import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart' as admob;
import 'package:yandex_mobileads/mobile_ads.dart' as yandex;
import '../ads/ad_config.dart';
import '../ads/storefront_geo_service.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';

/// Non-intrusive Banner Ad Widget with StoreKit Geo-Routing + Sequential Fallback:
/// - Yandex-primary geos: tries Yandex (`R-M-20525793-1`) -> falls back to AdMob (`ca-app-pub-6687779687898901/4276967877`)
/// - Global geos: tries AdMob (`ca-app-pub-6687779687898901/4276967877`) -> falls back to Yandex (`R-M-20525793-1`)
/// Safely collapses to 0px on desktop/web/tests or when offline.
class Vi6AdBanner extends StatefulWidget {
  const Vi6AdBanner({super.key});

  @override
  State<Vi6AdBanner> createState() => _Vi6AdBannerState();
}

class _Vi6AdBannerState extends State<Vi6AdBanner> {
  admob.BannerAd? _admobBanner;
  bool _admobLoaded = false;

  yandex.BannerAd? _yandexBanner;
  StreamSubscription<yandex.BannerAdLoadState>? _yandexSub;
  bool _yandexLoaded = false;

  int _attemptIndex = 0;
  List<AdNetwork> _waterfall = const [AdNetwork.admob, AdNetwork.yandex];
  bool _started = false;

  bool get _isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started || !_isMobile) return;
    _started = true;
    final geo = Vi6Scope.of(context).adGeo;
    if (geo != null) {
      _waterfall = geo.waterfall;
    }
    _tryCurrentNetwork();
  }

  void _tryCurrentNetwork() {
    if (!mounted || _attemptIndex >= _waterfall.length) return;
    final net = _waterfall[_attemptIndex];
    if (net == AdNetwork.admob) {
      _loadAdMob();
    } else {
      _loadYandex();
    }
  }

  void _advanceFallback() {
    _attemptIndex++;
    if (_attemptIndex < _waterfall.length) {
      _tryCurrentNetwork();
    }
  }

  Future<void> _loadAdMob() async {
    try {
      await admob.MobileAds.instance.initialize();
      final banner = admob.BannerAd(
        adUnitId: AdConfig.admobBannerUnitId,
        size: admob.AdSize.banner,
        request: const admob.AdRequest(),
        listener: admob.BannerAdListener(
          onAdLoaded: (ad) {
            if (!mounted) {
              ad.dispose();
              return;
            }
            setState(() {
              _admobBanner = ad as admob.BannerAd;
              _admobLoaded = true;
            });
          },
          onAdFailedToLoad: (ad, _) {
            ad.dispose();
            if (mounted) _advanceFallback();
          },
        ),
      );
      await banner.load();
    } catch (_) {
      if (mounted) _advanceFallback();
    }
  }

  Future<void> _loadYandex() async {
    try {
      await yandex.YandexAds.initialize();
      if (!mounted) return;
      final widthDp = MediaQuery.of(context).size.width.round().clamp(300, 728);
      final banner = yandex.BannerAd(
        adSize: yandex.BannerAdSize.sticky(width: widthDp - 36),
      );
      _yandexSub?.cancel();
      _yandexSub = banner.loadStateStream.listen((state) {
        if (!mounted) return;
        if (state is yandex.BannerAdLoadStateLoaded) {
          setState(() {
            _yandexBanner = banner;
            _yandexLoaded = true;
          });
        } else if (state is yandex.BannerAdLoadStateError) {
          banner.destroy();
          _advanceFallback();
        }
      });
      await banner.load(yandex.AdRequest(adUnitId: AdConfig.yandexBannerUnitId));
    } catch (_) {
      if (mounted) _advanceFallback();
    }
  }

  @override
  void dispose() {
    _yandexSub?.cancel();
    _yandexBanner?.destroy();
    _admobBanner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isMobile) return const SizedBox.shrink();

    if (_admobLoaded && _admobBanner != null) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        alignment: Alignment.center,
        width: _admobBanner!.size.width.toDouble(),
        height: _admobBanner!.size.height.toDouble(),
        decoration: BoxDecoration(
          color: Vi6Colors.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: admob.AdWidget(ad: _admobBanner!),
      );
    }

    if (_yandexLoaded && _yandexBanner != null) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Vi6Colors.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: yandex.AdWidget(bannerAd: _yandexBanner!),
      );
    }

    return const SizedBox.shrink();
  }
}
