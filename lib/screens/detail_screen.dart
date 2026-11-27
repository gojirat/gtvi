import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rate_prompt_dialog.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';
import 'share_card_screen.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.item});
  final CatalogItem item;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _spoilerRevealed = false;
  bool _recordedVisit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_recordedVisit) {
      _recordedVisit = true;
      Vi6Scope.of(context).recordDetailVisitAndMaybeShowInterstitial();
    }
  }

  void _openLightbox(String asset) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.transparent),
          body: Center(
            child: InteractiveViewer(
              maxScale: 4,
              child: Image.asset(asset, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final item = widget.item;
    final region = Vi6SeedData.regionById(item.regionId);
    final spawns = store.spawnsForItem(item.id);
    final saved = store.isItemSaved(item.id);
    final collected = store.isItemCollected(item.id);
    final gated = store.isSpoilerGated(item) && !_spoilerRevealed;
    final accent = item.category.accent;

    final linkedItems = item.linkedIds
        .map(Vi6SeedData.itemById)
        .whereType<CatalogItem>()
        .toList();

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: CustomScrollView(
        slivers: [
          // Collapsing Hero Header
          SliverAppBar(
            expandedHeight: item.imageAsset != null ? 260 : 190,
            pinned: true,
            backgroundColor: Vi6Colors.bg,
            actions: [
              IconButton(
                tooltip: 'Create Share Card',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ShareCardScreen.item(
                      item: item,
                      collected: collected,
                    ),
                  ),
                ),
                icon: const Icon(Icons.style_rounded),
              ),
              IconButton(
                tooltip: saved ? 'Remove Bookmark' : 'Bookmark',
                onPressed: () async {
                  final res = await store.toggleItemSaved(item.id);
                  if (res == null && context.mounted) {
                    await showRewardedUnlockSheet(
                      context,
                      perk: RewardedPerk.unlimitedSaves,
                    );
                  }
                },
                icon: Icon(
                  saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: saved ? Vi6Colors.vicePink : Vi6Colors.textPrimary,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: GestureDetector(
                onTap: item.imageAsset != null
                    ? () => _openLightbox(item.imageAsset!)
                    : null,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (item.imageAsset != null)
                      Image.asset(item.imageAsset!, fit: BoxFit.cover)
                    else
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              accent.withValues(alpha: 0.25),
                              Vi6Colors.bg,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 30),
                            child: Vi6PinBadge(
                              pinAsset: item.pinAsset,
                              size: 84,
                              accentColor: accent,
                            ),
                          ),
                        ),
                      ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.35),
                            Colors.transparent,
                            Vi6Colors.bg,
                          ],
                          stops: const [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Identity Block
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: accent.withValues(alpha: 0.45)),
                      ),
                      child: Text(
                        item.category.title.toUpperCase(),
                        style: TextStyle(
                          color: accent,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    Vi6ConfidencePill(label: item.confidence),
                    if (item.editionExclusive)
                      Vi6EditionBadge(
                        ownedUltimate: store.edition == GameEdition.ultimate,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  item.name,
                  style: Vi6Theme.display(34, letterSpacing: 1.3, height: 1.05),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    color: Vi6Colors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),

                // Action Bar (Collect / Save / Map / Share Card)
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await store.toggleItemCollected(item.id);
                          if (context.mounted && store.consumePendingRatePrompt()) {
                            await showVi6RateDialog(context);
                          }
                        },
                        icon: Icon(
                          collected
                              ? Icons.check_circle_rounded
                              : Icons.add_circle_outline_rounded,
                          size: 19,
                        ),
                        label: Text(
                          collected
                              ? item.category.collectedLabel.toUpperCase()
                              : item.category.collectLabel.toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              collected ? Vi6Colors.leonidaGreen : accent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (spawns.isNotEmpty)
                      _IconActionBtn(
                        icon: Icons.map_rounded,
                        tooltip: 'Show on Map',
                        accent: Vi6Colors.oceanCyan,
                        onTap: () {
                          final sp = spawns.first;
                          Navigator.of(context).popUntil((r) => r.isFirst);
                          store.focusOnMap(
                            MapFocusRequest(x: sp.x, y: sp.y, spawnId: sp.id),
                          );
                        },
                      ),
                    if (spawns.isNotEmpty) const SizedBox(width: 8),
                    _IconActionBtn(
                      icon: Icons.style_rounded,
                      tooltip: 'Share Card',
                      accent: Vi6Colors.vicePink,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ShareCardScreen.item(
                            item: item,
                            collected: collected,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Description / Spoiler Gate
                if (gated)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Vi6Colors.sunsetGold.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Vi6Colors.sunsetGold.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.visibility_off_rounded,
                                color: Vi6Colors.sunsetGold, size: 19),
                            const SizedBox(width: 8),
                            Text(
                              '${AppLocalizations.of(context)!.spoilerShield} • ${AppLocalizations.of(context)!.chapter.toUpperCase()} ${item.spoilerChapter}',
                              style: Vi6Theme.display(
                                18,
                                color: Vi6Colors.sunsetGold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.spoilerFreeDescription ??
                              'Hidden to match your Story Progress (Chapter ${store.storyChapter}).',
                          style: const TextStyle(
                            color: Vi6Colors.textSecondary,
                            fontSize: 13.5,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () => setState(() => _spoilerRevealed = true),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Vi6Colors.sunsetGold,
                            side: const BorderSide(color: Vi6Colors.sunsetGold),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Tap to reveal what happens'),
                        ),
                      ],
                    ),
                  )
                else
                  Text(
                    item.description,
                    style: const TextStyle(
                      color: Vi6Colors.textPrimary,
                      fontSize: 14.5,
                      height: 1.55,
                    ),
                  ),

                // Stats & Vehicle On/Off-Road Ratings
                if (item.stats.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Performance & Stats'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Vi6Colors.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Vi6Colors.border),
                    ),
                    child: Column(
                      children: [
                        for (final entry in item.stats.entries)
                          Vi6StatBar(
                            label: entry.key,
                            value: entry.value,
                            accent: accent,
                          ),
                        if (item.onRoadRating != null &&
                            item.offRoadRating != null) ...[
                          const Divider(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: _RatingTile(
                                  asset: 'assets/images/rating_onroad.png',
                                  label: 'On-Road',
                                  score: item.onRoadRating!,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _RatingTile(
                                  asset: 'assets/images/rating_offroad.png',
                                  label: 'Off-Road',
                                  score: item.offRoadRating!,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                // Vitals Block (Food / Consumables)
                if (item.vitals != null) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Vitals Restore'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _VitalTile(
                        asset: 'assets/images/vital_health.png',
                        label: 'Health',
                        value: '+${item.vitals!.health}%',
                        color: Vi6Colors.leonidaGreen,
                      ),
                      const SizedBox(width: 8),
                      _VitalTile(
                        asset: 'assets/images/vital_stamina.png',
                        label: 'Stamina',
                        value: '+${item.vitals!.stamina}%',
                        color: Vi6Colors.oceanCyan,
                      ),
                      const SizedBox(width: 8),
                      _VitalTile(
                        asset: 'assets/images/vital_focus.png',
                        label: 'Focus',
                        value: '+${item.vitals!.focus}%',
                        color: Vi6Colors.sunsetGold,
                      ),
                    ],
                  ),
                ],

                // Specs Table
                if (item.specs.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Specifications'),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Vi6Colors.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Vi6Colors.border),
                    ),
                    child: Column(
                      children: [
                        for (final e in item.specs.entries)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Vi6Colors.borderSubtle),
                              ),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  e.key,
                                  style: const TextStyle(
                                    color: Vi6Colors.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    e.value,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      color: Vi6Colors.textPrimary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],

                // Map & Spawn Locations Section
                const SizedBox(height: 22),
                Vi6SectionHeader(
                  title: 'Location & Spawns',
                  subtitle: '${region.name} • ${spawns.length} marked spot(s)',
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    final targetX = spawns.isNotEmpty ? spawns.first.x : region.x;
                    final targetY = spawns.isNotEmpty ? spawns.first.y : region.y;
                    final spawnId = spawns.isNotEmpty ? spawns.first.id : null;
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    store.focusOnMap(
                      MapFocusRequest(x: targetX, y: targetY, spawnId: spawnId),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                      height: 146,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            'assets/images/map_region.jpg',
                            fit: BoxFit.cover,
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.42),
                            ),
                          ),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Vi6PinBadge(
                                  pinAsset: item.pinAsset,
                                  size: 46,
                                  accentColor: accent,
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(99),
                                    border: Border.all(
                                      color: accent.withValues(alpha: 0.6),
                                    ),
                                  ),
                                  child: Text(
                                    'View in ${region.name} on Map →',
                                    style: TextStyle(
                                      color: accent,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (spawns.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final sp in spawns)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Vi6Colors.surfaceCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Vi6Colors.border),
                      ),
                      child: Row(
                        children: [
                          Vi6PinBadge(
                            pinAsset: sp.pinAsset,
                            size: 34,
                            accentColor: accent,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sp.title,
                                  style: const TextStyle(
                                    color: Vi6Colors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                Text(
                                  sp.description,
                                  style: const TextStyle(
                                    color: Vi6Colors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).popUntil((r) => r.isFirst);
                              store.focusOnMap(
                                MapFocusRequest(x: sp.x, y: sp.y, spawnId: sp.id),
                              );
                            },
                            icon: const Icon(Icons.near_me_rounded,
                                color: Vi6Colors.oceanCyan, size: 19),
                          ),
                        ],
                      ),
                    ),
                ],

                // Obtain Methods
                if (item.obtainMethods.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  const Vi6SectionHeader(title: 'How to Get It'),
                  const SizedBox(height: 8),
                  for (final m in item.obtainMethods)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.arrow_right_rounded, color: accent, size: 20),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              m,
                              style: const TextStyle(
                                color: Vi6Colors.textSecondary,
                                fontSize: 13.5,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],

                // Radio Tracklist
                if (item.tracklist.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Tracklist'),
                  const SizedBox(height: 10),
                  Material(
                    color: Vi6Colors.surfaceCard,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Vi6Colors.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        for (int i = 0; i < item.tracklist.length; i++)
                          ListTile(
                            dense: true,
                            leading: Text(
                              '${i + 1}'.padLeft(2, '0'),
                              style: Vi6Theme.display(18, color: Vi6Colors.vicePink),
                            ),
                            title: Text(
                              item.tracklist[i].title,
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              item.tracklist[i].artist,
                              style: const TextStyle(
                                  color: Vi6Colors.textSecondary, fontSize: 12),
                            ),
                            trailing: item.tracklist[i].year != null
                                ? Text(
                                    item.tracklist[i].year!,
                                    style: const TextStyle(
                                      color: Vi6Colors.textMuted,
                                      fontSize: 12,
                                    ),
                                  )
                                : null,
                          ),
                      ],
                    ),
                  ),
                ],

                // Guide Body Sections
                if (item.guideSections.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Walkthrough'),
                  const SizedBox(height: 10),
                  for (final sec in item.guideSections)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Vi6Colors.surfaceCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Vi6Colors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sec.heading,
                            style: const TextStyle(
                              color: Vi6Colors.oceanCyan,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            sec.body,
                            style: const TextStyle(
                              color: Vi6Colors.textSecondary,
                              fontSize: 13.5,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],

                // Notes
                if (item.notes.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Vi6SectionHeader(title: 'Field Notes'),
                  const SizedBox(height: 8),
                  for (final n in item.notes)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        '• $n',
                        style: const TextStyle(
                          color: Vi6Colors.textSecondary,
                          fontSize: 13,
                          height: 1.45,
                        ),
                      ),
                    ),
                ],

                // Linked Connections
                if (linkedItems.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Vi6SectionHeader(title: 'Connected Entries'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 82,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: linkedItems.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, idx) {
                        final linked = linkedItems[idx];
                        return GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(item: linked),
                            ),
                          ),
                          child: Container(
                            width: 210,
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: Vi6Colors.surfaceCard,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Vi6Colors.border),
                            ),
                            child: Row(
                              children: [
                                Vi6PinBadge(
                                  pinAsset: linked.pinAsset,
                                  size: 38,
                                  accentColor: linked.category.accent,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        linked.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Vi6Colors.textPrimary,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                        ),
                                      ),
                                      Text(
                                        linked.category.singular,
                                        style: const TextStyle(
                                          color: Vi6Colors.textMuted,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconActionBtn extends StatelessWidget {
  const _IconActionBtn({
    required this.icon,
    required this.tooltip,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Vi6Colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: accent.withValues(alpha: 0.5)),
          ),
          child: Icon(icon, color: accent, size: 21),
        ),
      ),
    );
  }
}

class _RatingTile extends StatelessWidget {
  const _RatingTile({
    required this.asset,
    required this.label,
    required this.score,
  });

  final String asset;
  final String label;
  final double score;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: Vi6Colors.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Vi6Colors.borderSubtle),
      ),
      child: Row(
        children: [
          Image.asset(asset, width: 22, height: 22),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 12),
            ),
          ),
          Text(
            '${score.toStringAsFixed(1)}/5',
            style: const TextStyle(
              color: Vi6Colors.sunsetGold,
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _VitalTile extends StatelessWidget {
  const _VitalTile({
    required this.asset,
    required this.label,
    required this.value,
    required this.color,
  });

  final String asset;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Vi6Colors.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Column(
          children: [
            Image.asset(asset, width: 24, height: 24),
            const SizedBox(height: 6),
            Text(value, style: Vi6Theme.display(20, color: color)),
            Text(label,
                style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
