import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ads/ad_config.dart';
import '../ads/ad_mediation_manager.dart';
import '../ads/storefront_geo_service.dart';
import '../data/seed_data.dart';
import '../models/catalog_models.dart';

/// Formerly-IAP perks unlocked permanently by watching 3 optional rewarded videos
/// (policy-safe: explicit opt-in per video, cumulative saved progress 0/3 -> 3/3).
enum RewardedPerk {
  unlimitedSaves('unlimited_saves', freeLimit: 5),
  unlimitedPins('unlimited_pins', freeLimit: 3),
  foilShareCards('foil_share_cards', freeLimit: 1),
  proMapTools('pro_map_tools', freeLimit: 0);

  const RewardedPerk(this.storageKey, {required this.freeLimit});
  final String storageKey;
  final int freeLimit;
}

class LanguageOption {
  const LanguageOption({
    required this.code,
    required this.nativeName,
    required this.regionTag,
  });

  final String? code; // null = System Default
  final String nativeName;
  final String regionTag;
}

class MapFocusRequest {
  const MapFocusRequest({
    required this.x,
    required this.y,
    this.spawnId,
    this.pinId,
    this.label,
  });

  final double x;
  final double y;
  final String? spawnId;
  final String? pinId;
  final String? label;
}

/// Central persistent store for VI6 (Zero IAP, AdMob + Yandex StoreKit Geo-Routing, 20 locales).
class Vi6Store extends ChangeNotifier {
  Vi6Store({AdMediationManager? ads}) : _ads = ads ?? AdMediationManager();

  SharedPreferences? _prefs;
  final AdMediationManager _ads;
  bool _loaded = false;

  bool _onboardingCompleted = false;
  CheatPlatform _platform = CheatPlatform.ps5;
  GameEdition _edition = GameEdition.standard;
  ProtagonistPref _protagonist = ProtagonistPref.both;
  int _storyChapter = 1;
  bool _alwaysRevealSpoilers = false;
  String _displayName = 'Leonida Explorer';
  String? _localeCode; // null = system default

  final Set<String> _savedItemIds = {};
  final Set<String> _savedCheatIds = {};
  final Set<String> _savedSpawnIds = {};
  final Set<String> _collectedItemIds = {};
  final Set<String> _verifiedSpawnIds = {};
  final List<PersonalPin> _personalPins = [];
  final List<SpawnPoint> _submittedSpawns = [];

  /// Persisted cumulative rewarded video counts per perk (0..3).
  final Map<RewardedPerk, int> _perkVideoCounts = {
    for (final perk in RewardedPerk.values) perk: 0,
  };

  int _activeTabIndex = 0;
  MapFocusRequest? _pendingMapFocus;
  StorefrontGeo? _adGeo;

  bool _reviewSubmitted = false;
  int _positiveActionCount = 0;
  int _nextReviewMilestone = 3;
  bool _pendingRatePrompt = false;
  int _detailVisitCount = 0;

  static const List<LanguageOption> supportedLanguageOptions = [
    LanguageOption(code: null, nativeName: 'System Default', regionTag: 'Auto'),
    LanguageOption(code: 'en', nativeName: 'English', regionTag: 'Global'),
    LanguageOption(code: 'es', nativeName: 'Español', regionTag: 'LATAM / ES'),
    LanguageOption(code: 'pt', nativeName: 'Português', regionTag: 'Brasil / PT'),
    LanguageOption(code: 'ar', nativeName: 'العربية', regionTag: 'MENA • RTL'),
    LanguageOption(code: 'id', nativeName: 'Bahasa Indonesia', regionTag: 'SEA'),
    LanguageOption(code: 'ms', nativeName: 'Bahasa Melayu', regionTag: 'SEA'),
    LanguageOption(code: 'vi', nativeName: 'Tiếng Việt', regionTag: 'SEA'),
    LanguageOption(code: 'th', nativeName: 'ไทย', regionTag: 'SEA'),
    LanguageOption(code: 'tl', nativeName: 'Tagalog / Filipino', regionTag: 'SEA'),
    LanguageOption(code: 'tr', nativeName: 'Türkçe', regionTag: 'TR / MENA'),
    LanguageOption(code: 'fr', nativeName: 'Français', regionTag: 'FR / CA'),
    LanguageOption(code: 'de', nativeName: 'Deutsch', regionTag: 'DACH'),
    LanguageOption(code: 'it', nativeName: 'Italiano', regionTag: 'IT'),
    LanguageOption(code: 'ru', nativeName: 'Русский', regionTag: 'CIS'),
    LanguageOption(code: 'pl', nativeName: 'Polski', regionTag: 'PL'),
    LanguageOption(code: 'hi', nativeName: 'हिन्दी', regionTag: 'India'),
    LanguageOption(code: 'fa', nativeName: 'فارسی', regionTag: 'MENA • RTL'),
    LanguageOption(code: 'ja', nativeName: '日本語', regionTag: 'JP'),
    LanguageOption(code: 'ko', nativeName: '한국어', regionTag: 'KR'),
    LanguageOption(code: 'zh', nativeName: '简体中文', regionTag: 'CN'),
  ];

  bool get loaded => _loaded;
  bool get onboardingCompleted => _onboardingCompleted;
  CheatPlatform get platform => _platform;
  GameEdition get edition => _edition;
  ProtagonistPref get protagonist => _protagonist;
  int get storyChapter => _storyChapter;
  bool get alwaysRevealSpoilers => _alwaysRevealSpoilers;
  String get displayName => _displayName;
  String? get localeCode => _localeCode;
  Locale? get locale => _localeCode == null ? null : Locale(_localeCode!);

  AdMediationManager get ads => _ads;
  StorefrontGeo? get adGeo => _adGeo ?? _ads.currentGeo;
  bool get reviewSubmitted => _reviewSubmitted;
  bool get hasPendingRatePrompt => _pendingRatePrompt;

  Set<String> get savedItemIds => Set.unmodifiable(_savedItemIds);
  Set<String> get savedCheatIds => Set.unmodifiable(_savedCheatIds);
  Set<String> get savedSpawnIds => Set.unmodifiable(_savedSpawnIds);
  Set<String> get collectedItemIds => Set.unmodifiable(_collectedItemIds);
  Set<String> get verifiedSpawnIds => Set.unmodifiable(_verifiedSpawnIds);
  List<PersonalPin> get personalPins => List.unmodifiable(_personalPins);
  List<SpawnPoint> get submittedSpawns => List.unmodifiable(_submittedSpawns);

  int get activeTabIndex => _activeTabIndex;
  MapFocusRequest? get pendingMapFocus => _pendingMapFocus;

  List<SpawnPoint> get allSpawns => [...Vi6SeedData.spawns, ..._submittedSpawns];

  int get totalSavedCount =>
      _savedItemIds.length + _savedCheatIds.length + _savedSpawnIds.length;

  int get totalCatalogCount => Vi6SeedData.items.length;

  int videosWatchedFor(RewardedPerk perk) => _perkVideoCounts[perk] ?? 0;

  int videosRemainingFor(RewardedPerk perk) =>
      (AdConfig.videosRequiredPerUnlock - videosWatchedFor(perk)).clamp(0, AdConfig.videosRequiredPerUnlock);

  bool isPerkUnlocked(RewardedPerk perk) =>
      videosWatchedFor(perk) >= AdConfig.videosRequiredPerUnlock;

  bool get canAddMoreSaves =>
      isPerkUnlocked(RewardedPerk.unlimitedSaves) ||
      totalSavedCount < RewardedPerk.unlimitedSaves.freeLimit;

  bool get canAddMorePins =>
      isPerkUnlocked(RewardedPerk.unlimitedPins) ||
      _personalPins.length < RewardedPerk.unlimitedPins.freeLimit;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    final p = _prefs!;
    _onboardingCompleted = p.getBool('vi6_onboarding_v1') ?? false;
    final plat = p.getString('vi6_cheat_platform_v1');
    _platform = plat == 'xbox' ? CheatPlatform.xbox : CheatPlatform.ps5;
    final ed = p.getString('vi6_edition_owned_v1');
    _edition = ed == 'ultimate' ? GameEdition.ultimate : GameEdition.standard;
    final prot = p.getString('vi6_protagonist_v1');
    _protagonist = switch (prot) {
      'jason' => ProtagonistPref.jason,
      'lucia' => ProtagonistPref.lucia,
      _ => ProtagonistPref.both,
    };
    _storyChapter = (p.getInt('vi6_story_chapter_v1') ?? 1).clamp(1, 6);
    _alwaysRevealSpoilers = p.getBool('vi6_reveal_spoilers_v1') ?? false;
    _displayName = p.getString('vi6_display_name_v1') ?? 'Leonida Explorer';
    _localeCode = p.getString('vi6_locale_v1');
    _reviewSubmitted = p.getBool('vi6_review_submitted_v1') ?? false;
    _positiveActionCount = p.getInt('vi6_positive_actions_v1') ?? 0;
    _nextReviewMilestone = p.getInt('vi6_next_review_milestone_v1') ?? 3;

    _savedItemIds
      ..clear()
      ..addAll(p.getStringList('vi6_saved_items_v1') ?? const []);
    _savedCheatIds
      ..clear()
      ..addAll(p.getStringList('vi6_saved_cheats_v1') ?? const []);
    _savedSpawnIds
      ..clear()
      ..addAll(p.getStringList('vi6_saved_spawns_v1') ?? const []);
    _collectedItemIds
      ..clear()
      ..addAll(p.getStringList('vi6_collected_v1') ?? const []);
    _verifiedSpawnIds
      ..clear()
      ..addAll(p.getStringList('vi6_verified_spawns_v1') ?? const []);

    for (final perk in RewardedPerk.values) {
      _perkVideoCounts[perk] =
          (p.getInt('vi6_perk_videos_${perk.storageKey}') ?? 0)
              .clamp(0, AdConfig.videosRequiredPerUnlock);
    }

    _personalPins.clear();
    final rawPins = p.getString('vi6_pins_v1');
    if (rawPins != null && rawPins.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawPins) as List<dynamic>;
        for (final entry in decoded) {
          if (entry is Map<String, dynamic>) {
            _personalPins.add(PersonalPin.fromJson(entry));
          }
        }
      } catch (_) {}
    }

    _submittedSpawns.clear();
    final rawSubs = p.getString('vi6_submissions_v1');
    if (rawSubs != null && rawSubs.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawSubs) as List<dynamic>;
        for (final entry in decoded) {
          if (entry is Map<String, dynamic>) {
            _submittedSpawns.add(SpawnPoint.fromJson(entry));
          }
        }
      } catch (_) {}
    }

    // Resolve StoreKit / SIM / Locale geo and pre-warm primary + fallback Ad SDKs.
    _adGeo = await _ads.initialize();

    _loaded = true;
    notifyListeners();
  }

  /// Records a positive user action and queues a polite Rate VI6 prompt at milestone.
  Future<void> recordPositiveAction() async {
    _positiveActionCount++;
    await _prefs?.setInt('vi6_positive_actions_v1', _positiveActionCount);
    if (!_reviewSubmitted && _positiveActionCount >= _nextReviewMilestone) {
      _pendingRatePrompt = true;
      notifyListeners();
    }
  }

  bool consumePendingRatePrompt() {
    if (!_pendingRatePrompt) return false;
    _pendingRatePrompt = false;
    return true;
  }

  Future<void> snoozeReviewPrompt() async {
    _pendingRatePrompt = false;
    _nextReviewMilestone = _positiveActionCount + 6;
    await _prefs?.setInt('vi6_next_review_milestone_v1', _nextReviewMilestone);
    notifyListeners();
  }

  Future<void> markReviewSubmitted() async {
    _reviewSubmitted = true;
    _pendingRatePrompt = false;
    await _prefs?.setBool('vi6_review_submitted_v1', true);
    notifyListeners();
  }

  Future<bool> openStoreReviewPage() async {
    return _ads.geoService.openStoreReview(preferDirectPage: true);
  }

  /// Shows a frequency-capped interstitial ad (every 5th detail page visit) via StoreKit Geo-Routing + Sequential Fallback.
  Future<void> recordDetailVisitAndMaybeShowInterstitial() async {
    _detailVisitCount++;
    if (_detailVisitCount % 5 == 0) {
      await _ads.showInterstitial();
    }
  }

  /// Watches 1 optional rewarded video via StoreKit Geo-Routing + Sequential Fallback
  /// (Yandex <-> AdMob). Immediately persists +1 progress toward the 3-video unlock.
  Future<MediationOutcome> watchVideoForPerk(RewardedPerk perk) async {
    final outcome = await _ads.showRewardedVideo();
    _adGeo = outcome.geo;
    if (outcome.rewardEarned) {
      final next = (videosWatchedFor(perk) + 1)
          .clamp(0, AdConfig.videosRequiredPerUnlock);
      _perkVideoCounts[perk] = next;
      await _prefs?.setInt('vi6_perk_videos_${perk.storageKey}', next);
      notifyListeners();
    }
    return outcome;
  }

  Future<void> setLocaleCode(String? code) async {
    _localeCode = code;
    notifyListeners();
    if (code == null) {
      await _prefs?.remove('vi6_locale_v1');
    } else {
      await _prefs?.setString('vi6_locale_v1', code);
    }
  }

  void setActiveTab(int index) {
    if (_activeTabIndex == index) return;
    _activeTabIndex = index;
    notifyListeners();
  }

  void focusOnMap(MapFocusRequest request) {
    _pendingMapFocus = request;
    _activeTabIndex = 1;
    notifyListeners();
  }

  MapFocusRequest? consumeMapFocus() {
    final req = _pendingMapFocus;
    _pendingMapFocus = null;
    return req;
  }

  Future<void> completeOnboarding() async {
    _onboardingCompleted = true;
    notifyListeners();
    await _prefs?.setBool('vi6_onboarding_v1', true);
  }

  Future<void> replayOnboarding() async {
    _onboardingCompleted = false;
    notifyListeners();
    await _prefs?.setBool('vi6_onboarding_v1', false);
  }

  Future<void> setPlatform(CheatPlatform value) async {
    _platform = value;
    notifyListeners();
    await _prefs?.setString(
      'vi6_cheat_platform_v1',
      value == CheatPlatform.xbox ? 'xbox' : 'ps5',
    );
  }

  Future<void> setEdition(GameEdition value) async {
    _edition = value;
    notifyListeners();
    await _prefs?.setString(
      'vi6_edition_owned_v1',
      value == GameEdition.ultimate ? 'ultimate' : 'standard',
    );
  }

  Future<void> setProtagonist(ProtagonistPref value) async {
    _protagonist = value;
    notifyListeners();
    await _prefs?.setString('vi6_protagonist_v1', value.name);
  }

  Future<void> setStoryChapter(int chapter) async {
    _storyChapter = chapter.clamp(1, 6);
    notifyListeners();
    await _prefs?.setInt('vi6_story_chapter_v1', _storyChapter);
  }

  Future<void> setAlwaysRevealSpoilers(bool value) async {
    _alwaysRevealSpoilers = value;
    notifyListeners();
    await _prefs?.setBool('vi6_reveal_spoilers_v1', value);
  }

  Future<void> setDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _displayName = trimmed;
    notifyListeners();
    await _prefs?.setString('vi6_display_name_v1', trimmed);
  }

  bool isSpoilerGated(CatalogItem item) {
    if (_alwaysRevealSpoilers) return false;
    return item.spoilerChapter > _storyChapter;
  }

  bool isItemSaved(String id) => _savedItemIds.contains(id);
  bool isCheatSaved(String id) => _savedCheatIds.contains(id);
  bool isSpawnSaved(String id) => _savedSpawnIds.contains(id);
  bool isItemCollected(String id) => _collectedItemIds.contains(id);
  bool isSpawnVerified(String id) => _verifiedSpawnIds.contains(id);

  /// Returns `true` if saved, `false` if removed, or `null` if blocked by free limit (caller opens 3-video unlock sheet).
  Future<bool?> toggleItemSaved(String id) async {
    if (_savedItemIds.contains(id)) {
      _savedItemIds.remove(id);
      notifyListeners();
      await _prefs?.setStringList('vi6_saved_items_v1', _savedItemIds.toList());
      return false;
    }
    if (!canAddMoreSaves) return null;
    _savedItemIds.add(id);
    notifyListeners();
    await _prefs?.setStringList('vi6_saved_items_v1', _savedItemIds.toList());
    return true;
  }

  Future<bool?> toggleCheatSaved(String id) async {
    if (_savedCheatIds.contains(id)) {
      _savedCheatIds.remove(id);
      notifyListeners();
      await _prefs?.setStringList('vi6_saved_cheats_v1', _savedCheatIds.toList());
      return false;
    }
    if (!canAddMoreSaves) return null;
    _savedCheatIds.add(id);
    notifyListeners();
    await _prefs?.setStringList('vi6_saved_cheats_v1', _savedCheatIds.toList());
    return true;
  }

  Future<bool?> toggleSpawnSaved(String id) async {
    if (_savedSpawnIds.contains(id)) {
      _savedSpawnIds.remove(id);
      notifyListeners();
      await _prefs?.setStringList('vi6_saved_spawns_v1', _savedSpawnIds.toList());
      return false;
    }
    if (!canAddMoreSaves) return null;
    _savedSpawnIds.add(id);
    notifyListeners();
    await _prefs?.setStringList('vi6_saved_spawns_v1', _savedSpawnIds.toList());
    return true;
  }

  Future<bool> toggleItemCollected(String id) async {
    final added = _collectedItemIds.add(id);
    if (!added) _collectedItemIds.remove(id);
    notifyListeners();
    await _prefs?.setStringList('vi6_collected_v1', _collectedItemIds.toList());
    if (added) await recordPositiveAction();
    return added;
  }

  Future<bool> toggleSpawnVerified(String id) async {
    final added = _verifiedSpawnIds.add(id);
    if (!added) _verifiedSpawnIds.remove(id);
    notifyListeners();
    await _prefs?.setStringList(
      'vi6_verified_spawns_v1',
      _verifiedSpawnIds.toList(),
    );
    return added;
  }

  Future<PersonalPin?> addPersonalPin({
    required String title,
    required String note,
    required int colorValue,
    required double x,
    required double y,
  }) async {
    if (!canAddMorePins) return null;
    final pin = PersonalPin(
      id: 'pin-${DateTime.now().microsecondsSinceEpoch}',
      title: title.trim().isEmpty ? 'Custom Pin' : title.trim(),
      note: note.trim(),
      colorValue: colorValue,
      x: x.clamp(0.05, 0.95),
      y: y.clamp(0.04, 0.92),
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );
    _personalPins.insert(0, pin);
    notifyListeners();
    await _persistPins();
    return pin;
  }

  Future<void> updatePersonalPin(PersonalPin updated) async {
    final idx = _personalPins.indexWhere((p) => p.id == updated.id);
    if (idx < 0) return;
    _personalPins[idx] = updated;
    notifyListeners();
    await _persistPins();
  }

  Future<void> deletePersonalPin(String id) async {
    _personalPins.removeWhere((p) => p.id == id);
    notifyListeners();
    await _persistPins();
  }

  Future<void> _persistPins() async {
    final encoded = jsonEncode(_personalPins.map((p) => p.toJson()).toList());
    await _prefs?.setString('vi6_pins_v1', encoded);
  }

  Future<SpawnPoint> submitSpawn({
    required String title,
    required CatalogCategory category,
    required String regionId,
    required double x,
    required double y,
    required String description,
    String? itemId,
    String? timeOfDay,
  }) async {
    final spawn = SpawnPoint(
      id: 'sub-${DateTime.now().microsecondsSinceEpoch}',
      itemId: itemId,
      title: title.trim(),
      category: category,
      pinAsset: category.pinAsset,
      regionId: regionId,
      x: x.clamp(0.06, 0.94),
      y: y.clamp(0.06, 0.65),
      description: description.trim(),
      timeOfDay: timeOfDay?.trim().isEmpty == true ? null : timeOfDay?.trim(),
      isUserSubmitted: true,
      status: 'Saved Locally',
    );
    _submittedSpawns.insert(0, spawn);
    notifyListeners();
    await _persistSubmissions();
    return spawn;
  }

  Future<void> deleteSubmission(String id) async {
    _submittedSpawns.removeWhere((s) => s.id == id);
    _savedSpawnIds.remove(id);
    notifyListeners();
    await _persistSubmissions();
  }

  Future<void> _persistSubmissions() async {
    final encoded =
        jsonEncode(_submittedSpawns.map((s) => s.toJson()).toList());
    await _prefs?.setString('vi6_submissions_v1', encoded);
  }

  Future<void> wipeAllLocalData() async {
    _savedItemIds.clear();
    _savedCheatIds.clear();
    _savedSpawnIds.clear();
    _collectedItemIds.clear();
    _verifiedSpawnIds.clear();
    _personalPins.clear();
    _submittedSpawns.clear();
    _storyChapter = 1;
    _alwaysRevealSpoilers = false;
    notifyListeners();
    await _prefs?.remove('vi6_saved_items_v1');
    await _prefs?.remove('vi6_saved_cheats_v1');
    await _prefs?.remove('vi6_saved_spawns_v1');
    await _prefs?.remove('vi6_collected_v1');
    await _prefs?.remove('vi6_verified_spawns_v1');
    await _prefs?.remove('vi6_pins_v1');
    await _prefs?.remove('vi6_submissions_v1');
    await _prefs?.setInt('vi6_story_chapter_v1', 1);
    await _prefs?.setBool('vi6_reveal_spoilers_v1', false);
  }

  List<SpawnPoint> spawnsForItem(String itemId) {
    return allSpawns.where((s) => s.itemId == itemId).toList();
  }

  List<CatalogItem> itemsForCategory(CatalogCategory category) {
    return Vi6SeedData.items.where((i) => i.category == category).toList();
  }

  List<CatalogItem> searchItems(String query, {CatalogCategory? category}) {
    final q = query.trim().toLowerCase();
    return Vi6SeedData.items.where((item) {
      if (category != null && item.category != category) return false;
      if (q.isEmpty) return true;
      final regionName = Vi6SeedData.regionById(item.regionId).name.toLowerCase();
      return item.name.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q) ||
          regionName.contains(q) ||
          item.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  List<CheatCode> searchCheats(String query, {String? category}) {
    final q = query.trim().toLowerCase();
    return Vi6SeedData.cheats.where((c) {
      if (category != null && category != 'All' && c.category != category) {
        return false;
      }
      if (q.isEmpty) return true;
      return c.title.toLowerCase().contains(q) ||
          c.effect.toLowerCase().contains(q) ||
          c.category.toLowerCase().contains(q) ||
          c.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }
}

class Vi6Scope extends InheritedNotifier<Vi6Store> {
  const Vi6Scope({
    super.key,
    required Vi6Store store,
    required super.child,
  }) : super(notifier: store);

  static Vi6Store of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<Vi6Scope>();
    assert(scope != null, 'Vi6Scope not found in widget tree');
    return scope!.notifier!;
  }
}
