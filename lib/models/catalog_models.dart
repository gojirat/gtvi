import 'package:flutter/material.dart';
import '../theme/vi6_theme.dart';

enum CheatPlatform {
  ps5('PlayStation 5', 'PS5'),
  xbox('Xbox Series X|S', 'Xbox');

  const CheatPlatform(this.fullLabel, this.shortLabel);
  final String fullLabel;
  final String shortLabel;
}

enum GameEdition {
  standard('Standard', 'Standard Edition'),
  ultimate('Ultimate', 'Ultimate Edition');

  const GameEdition(this.shortLabel, this.fullLabel);
  final String shortLabel;
  final String fullLabel;
}

enum ProtagonistPref {
  both('Both', 'Jason & Lucia'),
  jason('Jason', 'Jason Duval'),
  lucia('Lucia', 'Lucia Caminos');

  const ProtagonistPref(this.shortLabel, this.fullLabel);
  final String shortLabel;
  final String fullLabel;
}

enum CatalogCategory {
  vehicles(
    id: 'vehicles',
    title: 'Vehicles',
    singular: 'Vehicle',
    pinAsset: 'assets/pins/vehiclestandout.png',
    accent: Vi6Colors.oceanCyan,
    collectLabel: 'Collect',
    collectedLabel: 'In Garage',
    icon: Icons.directions_car_filled_rounded,
  ),
  weapons(
    id: 'weapons',
    title: 'Weapons',
    singular: 'Weapon',
    pinAsset: 'assets/pins/weapon.png',
    accent: Vi6Colors.wantedRed,
    collectLabel: 'Collect',
    collectedLabel: 'Owned',
    icon: Icons.gps_fixed_rounded,
  ),
  characters(
    id: 'characters',
    title: 'Characters',
    singular: 'Character',
    pinAsset: 'assets/pins/character.png',
    accent: Vi6Colors.vicePink,
    collectLabel: 'Mark Met',
    collectedLabel: 'Met',
    icon: Icons.people_alt_rounded,
  ),
  missions(
    id: 'missions',
    title: 'Missions',
    singular: 'Mission',
    pinAsset: 'assets/pins/missionstory.png',
    accent: Vi6Colors.sunsetGold,
    collectLabel: 'Complete',
    collectedLabel: 'Completed',
    icon: Icons.flag_rounded,
  ),
  collectibles(
    id: 'collectibles',
    title: 'Collectibles',
    singular: 'Collectible',
    pinAsset: 'assets/pins/collectible.png',
    accent: Vi6Colors.viceLavender,
    collectLabel: 'Collect',
    collectedLabel: 'Collected',
    icon: Icons.auto_awesome_rounded,
  ),
  animals(
    id: 'animals',
    title: 'Wildlife',
    singular: 'Animal',
    pinAsset: 'assets/pins/animal.png',
    accent: Vi6Colors.leonidaGreen,
    collectLabel: 'Mark Studied',
    collectedLabel: 'Studied',
    icon: Icons.pets_rounded,
  ),
  locations(
    id: 'locations',
    title: 'Locations',
    singular: 'Location',
    pinAsset: 'assets/pins/marker.png',
    accent: Vi6Colors.viceMint,
    collectLabel: 'Mark Visited',
    collectedLabel: 'Visited',
    icon: Icons.location_city_rounded,
  ),
  shops(
    id: 'shops',
    title: 'Shops & Mods',
    singular: 'Shop',
    pinAsset: 'assets/pins/modshop.png',
    accent: Vi6Colors.periwinkle,
    collectLabel: 'Mark Visited',
    collectedLabel: 'Visited',
    icon: Icons.storefront_rounded,
  ),
  properties(
    id: 'properties',
    title: 'Properties',
    singular: 'Property',
    pinAsset: 'assets/pins/safehouse.png',
    accent: Vi6Colors.sunsetGold,
    collectLabel: 'Mark Owned',
    collectedLabel: 'Owned',
    icon: Icons.home_work_rounded,
  ),
  gangs(
    id: 'gangs',
    title: 'Gangs & Ops',
    singular: 'Faction',
    pinAsset: 'assets/pins/opcriminals.png',
    accent: Vi6Colors.dangerCrimson,
    collectLabel: 'Mark Known',
    collectedLabel: 'Known',
    icon: Icons.shield_rounded,
  ),
  robberies(
    id: 'robberies',
    title: 'Robberies',
    singular: 'Robbery',
    pinAsset: 'assets/pins/robberycompound.png',
    accent: Vi6Colors.blushCoral,
    collectLabel: 'Complete',
    collectedLabel: 'Hit',
    icon: Icons.savings_rounded,
  ),
  activities(
    id: 'activities',
    title: 'Activities',
    singular: 'Activity',
    pinAsset: 'assets/pins/sports.png',
    accent: Vi6Colors.viceMint,
    collectLabel: 'Mark Done',
    collectedLabel: 'Done',
    icon: Icons.sports_esports_rounded,
  ),
  radio(
    id: 'radio',
    title: 'Radio & Music',
    singular: 'Station',
    pinAsset: 'assets/pins/uniqueplaylist.png',
    accent: Vi6Colors.vicePink,
    collectLabel: 'Favourite',
    collectedLabel: 'Tuned In',
    icon: Icons.radio_rounded,
  ),
  guides(
    id: 'guides',
    title: 'How-To Guides',
    singular: 'Guide',
    pinAsset: 'assets/pins/book.png',
    accent: Vi6Colors.oceanCyan,
    collectLabel: 'Mark Read',
    collectedLabel: 'Read',
    icon: Icons.menu_book_rounded,
  );

  const CatalogCategory({
    required this.id,
    required this.title,
    required this.singular,
    required this.pinAsset,
    required this.accent,
    required this.collectLabel,
    required this.collectedLabel,
    required this.icon,
  });

  final String id;
  final String title;
  final String singular;
  final String pinAsset;
  final Color accent;
  final String collectLabel;
  final String collectedLabel;
  final IconData icon;

  static CatalogCategory fromId(String id) {
    return CatalogCategory.values.firstWhere(
      (c) => c.id == id,
      orElse: () => CatalogCategory.locations,
    );
  }
}

class RegionInfo {
  const RegionInfo({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.type,
    required this.x,
    required this.y,
    this.parentRegionId,
  });

  final String id;
  final String name;
  final String tagline;
  final String description;
  final String type; // 'region' | 'district'
  /// Normalized coordinates (0..1) mapped onto assets/images/map_state.jpg.
  final double x;
  final double y;
  final String? parentRegionId;
}

class RadioTrack {
  const RadioTrack({
    required this.title,
    required this.artist,
    this.year,
  });

  final String title;
  final String artist;
  final String? year;
}

class GuideSection {
  const GuideSection({required this.heading, required this.body});
  final String heading;
  final String body;
}

class ItemVitals {
  const ItemVitals({
    required this.health,
    required this.stamina,
    required this.focus,
  });

  final int health;
  final int stamina;
  final int focus;
}

class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.regionId,
    required this.description,
    required this.pinAsset,
    this.imageAsset,
    this.spoilerFreeDescription,
    this.spoilerChapter = 0,
    this.editionExclusive = false,
    this.protagonist,
    this.price,
    this.stats = const {},
    this.specs = const {},
    this.onRoadRating,
    this.offRoadRating,
    this.vitals,
    this.obtainMethods = const [],
    this.unlockNote,
    this.notes = const [],
    this.tags = const [],
    this.tracklist = const [],
    this.guideSections = const [],
    this.linkedIds = const [],
    this.confidence = 'Confirmed',
    this.wantedStars = 0,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String subtitle;
  final CatalogCategory category;
  final String regionId;
  final String description;
  final String pinAsset;
  final String? imageAsset;
  final String? spoilerFreeDescription;
  /// 0 means spoiler-free; >=1 hides full description when user storyChapter < spoilerChapter.
  final int spoilerChapter;
  final bool editionExclusive;
  final String? protagonist; // 'Jason' | 'Lucia' | 'Both' | 'Your choice'
  final String? price;
  /// 0..100 stat bars (e.g. Speed, Acceleration, Braking, Handling or Damage, Fire Rate, Accuracy, Range).
  final Map<String, int> stats;
  final Map<String, String> specs;
  final double? onRoadRating; // 1.0..5.0
  final double? offRoadRating; // 1.0..5.0
  final ItemVitals? vitals;
  final List<String> obtainMethods;
  final String? unlockNote;
  final List<String> notes;
  final List<String> tags;
  final List<RadioTrack> tracklist;
  final List<GuideSection> guideSections;
  final List<String> linkedIds;
  final String confidence; // 'Confirmed' | 'Observed' | 'Reported'
  final int wantedStars; // 0..5 for share card flavor
  final bool isFeatured;
}

class SpawnPoint {
  const SpawnPoint({
    required this.id,
    required this.title,
    required this.category,
    required this.pinAsset,
    required this.regionId,
    required this.x,
    required this.y,
    required this.description,
    this.itemId,
    this.timeOfDay,
    this.isUserSubmitted = false,
    this.status = 'Verified',
  });

  final String id;
  final String? itemId;
  final String title;
  final CatalogCategory category;
  final String pinAsset;
  final String regionId;
  /// Normalized (0..1) coordinates on map_state.jpg.
  final double x;
  final double y;
  final String description;
  final String? timeOfDay;
  final bool isUserSubmitted;
  final String status;

  Map<String, dynamic> toJson() => {
        'id': id,
        'itemId': itemId,
        'title': title,
        'category': category.id,
        'pinAsset': pinAsset,
        'regionId': regionId,
        'x': x,
        'y': y,
        'description': description,
        'timeOfDay': timeOfDay,
        'isUserSubmitted': isUserSubmitted,
        'status': status,
      };

  factory SpawnPoint.fromJson(Map<String, dynamic> json) => SpawnPoint(
        id: json['id'] as String,
        itemId: json['itemId'] as String?,
        title: json['title'] as String,
        category: CatalogCategory.fromId(json['category'] as String),
        pinAsset: json['pinAsset'] as String,
        regionId: json['regionId'] as String,
        x: (json['x'] as num).toDouble(),
        y: (json['y'] as num).toDouble(),
        description: json['description'] as String,
        timeOfDay: json['timeOfDay'] as String?,
        isUserSubmitted: json['isUserSubmitted'] as bool? ?? true,
        status: json['status'] as String? ?? 'Local',
      );
}

class CheatCode {
  const CheatCode({
    required this.id,
    required this.title,
    required this.category,
    required this.effect,
    required this.ps5Sequence,
    required this.xboxSequence,
    this.phoneNumber,
    this.unlockSteps = const [],
    this.caution,
    this.confidence = 'Classic',
    this.sourceTitle = 'Community Verified Compendium',
    this.sourceNote = 'Mapped to standard Leonida controller layout',
    this.tags = const [],
  });

  final String id;
  final String title;
  final String category; // 'Player' | 'World' | 'Vehicles' | 'Combat' | 'Wanted'
  final String effect;
  final List<String> ps5Sequence;
  final List<String> xboxSequence;
  final String? phoneNumber;
  final List<String> unlockSteps;
  final String? caution;
  final String confidence; // 'Confirmed' | 'Reported' | 'Classic'
  final String sourceTitle;
  final String sourceNote;
  final List<String> tags;

  List<String> sequenceFor(CheatPlatform platform) =>
      platform == CheatPlatform.ps5 ? ps5Sequence : xboxSequence;

  String formattedCodeFor(CheatPlatform platform) =>
      sequenceFor(platform).join(' • ');
}

class PersonalPin {
  const PersonalPin({
    required this.id,
    required this.title,
    required this.note,
    required this.colorValue,
    required this.x,
    required this.y,
    required this.createdAtMs,
  });

  final String id;
  final String title;
  final String note;
  final int colorValue;
  final double x;
  final double y;
  final int createdAtMs;

  Color get color => Color(colorValue);

  PersonalPin copyWith({
    String? title,
    String? note,
    int? colorValue,
    double? x,
    double? y,
  }) =>
      PersonalPin(
        id: id,
        title: title ?? this.title,
        note: note ?? this.note,
        colorValue: colorValue ?? this.colorValue,
        x: x ?? this.x,
        y: y ?? this.y,
        createdAtMs: createdAtMs,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'note': note,
        'colorValue': colorValue,
        'x': x,
        'y': y,
        'createdAtMs': createdAtMs,
      };

  factory PersonalPin.fromJson(Map<String, dynamic> json) => PersonalPin(
        id: json['id'] as String,
        title: json['title'] as String,
        note: json['note'] as String? ?? '',
        colorValue: json['colorValue'] as int? ?? 0xFFD68AB5,
        x: (json['x'] as num).toDouble(),
        y: (json['y'] as num).toDouble(),
        createdAtMs: json['createdAtMs'] as int? ?? 0,
      );
}
