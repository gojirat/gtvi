import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';
import 'detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  int _mode = 0; // 0: Saved, 1: Collection, 2: My Pins

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;

    final savedItems = Vi6SeedData.items
        .where((i) => store.isItemSaved(i.id))
        .toList();
    final savedSpawns = store.allSpawns
        .where((s) => store.isSpawnSaved(s.id))
        .toList();
    final savedCheats = Vi6SeedData.cheats
        .where((c) => store.isCheatSaved(c.id))
        .toList();
    final collectedItems = Vi6SeedData.items
        .where((i) => store.isItemCollected(i.id))
        .toList();
    final pins = store.personalPins;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Vi6Colors.bg,
            titleSpacing: 18,
            title: Text(l10n.myStuff,
                style: Vi6Theme.display(28, letterSpacing: 1.5)),
          ),

          // Mode Switch Row
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Vi6Colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Vi6Colors.border),
                ),
                child: Row(
                  children: [
                    _ModeTab(
                      label: '${l10n.saved} (${store.totalSavedCount})',
                      selected: _mode == 0,
                      onTap: () => setState(() => _mode = 0),
                    ),
                    _ModeTab(
                      label: '${l10n.collection} (${collectedItems.length})',
                      selected: _mode == 1,
                      onTap: () => setState(() => _mode = 1),
                    ),
                    _ModeTab(
                      label: '${l10n.myPins} (${pins.length})',
                      selected: _mode == 2,
                      onTap: () => setState(() => _mode = 2),
                    ),
                  ],
                ),
              ),
            ),
          ),

          if (_mode == 0)
            ..._buildSavedSlivers(
              context,
              store,
              savedItems,
              savedSpawns,
              savedCheats,
            )
          else if (_mode == 1)
            ..._buildCollectionSlivers(context, store, collectedItems)
          else
            ..._buildPinsSlivers(context, store, pins),

          const SliverToBoxAdapter(child: SizedBox(height: 110)),
        ],
      ),
    );
  }

  List<Widget> _buildSavedSlivers(
    BuildContext context,
    Vi6Store store,
    List<CatalogItem> items,
    List<SpawnPoint> spawns,
    List<CheatCode> cheats,
  ) {
    if (items.isEmpty && spawns.isEmpty && cheats.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _EmptyState(
            icon: Icons.bookmark_border_rounded,
            title: 'Nothing saved yet',
            body:
                'Tap the bookmark on any item, spawn location or cheat to keep it here. Unlimited saves, stored right on your device.',
          ),
        ),
      ];
    }

    return [
      if (items.isNotEmpty) ...[
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(18, 4, 18, 8),
            child: Vi6SectionHeader(title: 'Saved Entries'),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: SliverList.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final item = items[idx];
              return _SavedRow(
                leading: Vi6PinBadge(
                  pinAsset: item.pinAsset,
                  size: 40,
                  accentColor: item.category.accent,
                ),
                title: item.name,
                subtitle: '${item.category.title} • ${Vi6SeedData.regionById(item.regionId).name}',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => DetailScreen(item: item)),
                ),
                onRemove: () => store.toggleItemSaved(item.id),
              );
            },
          ),
        ),
      ],
      if (spawns.isNotEmpty) ...[
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(18, 18, 18, 8),
            child: Vi6SectionHeader(title: 'Saved Spawn Locations'),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: SliverList.separated(
            itemCount: spawns.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final sp = spawns[idx];
              return _SavedRow(
                leading: Vi6PinBadge(
                  pinAsset: sp.pinAsset,
                  size: 40,
                  accentColor: sp.category.accent,
                ),
                title: sp.title,
                subtitle: 'Map Spawn • ${Vi6SeedData.regionById(sp.regionId).name}',
                onTap: () => store.focusOnMap(
                  MapFocusRequest(x: sp.x, y: sp.y, spawnId: sp.id),
                ),
                onRemove: () => store.toggleSpawnSaved(sp.id),
              );
            },
          ),
        ),
      ],
      if (cheats.isNotEmpty) ...[
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(18, 18, 18, 8),
            child: Vi6SectionHeader(title: 'Saved Cheats'),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: SliverList.separated(
            itemCount: cheats.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final ch = cheats[idx];
              return _SavedRow(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Vi6Colors.viceLavender.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Vi6Colors.viceLavender.withValues(alpha: 0.5),
                    ),
                  ),
                  child: const Icon(Icons.gamepad_rounded,
                      color: Vi6Colors.viceLavender, size: 20),
                ),
                title: ch.title,
                subtitle: ch.formattedCodeFor(store.platform),
                onTap: () => store.setActiveTab(2),
                onRemove: () => store.toggleCheatSaved(ch.id),
              );
            },
          ),
        ),
      ],
    ];
  }

  List<Widget> _buildCollectionSlivers(
    BuildContext context,
    Vi6Store store,
    List<CatalogItem> collected,
  ) {
    final pct = store.totalCatalogCount == 0
        ? 0.0
        : collected.length / store.totalCatalogCount;

    if (collected.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _EmptyState(
            icon: Icons.auto_awesome_outlined,
            title: 'Your collection is empty',
            body:
                'Tap Collect on anything you have in the game, Mark Studied on wildlife, or Complete on a mission. It will show up here without limits.',
          ),
        ),
      ];
    }

    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Vi6Colors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Vi6Colors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${collected.length} OF ${store.totalCatalogCount} COLLECTED',
                      style: Vi6Theme.display(19, color: Vi6Colors.leonidaGreen),
                    ),
                    const Spacer(),
                    Text(
                      '${(pct * 100).round()}%',
                      style: const TextStyle(
                        color: Vi6Colors.textPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: pct,
                    minHeight: 7,
                    backgroundColor: Vi6Colors.surfaceHigh,
                    valueColor: const AlwaysStoppedAnimation(Vi6Colors.leonidaGreen),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final item = collected[index];
              return Vi6CatalogCard(
                item: item,
                isSaved: store.isItemSaved(item.id),
                isCollected: true,
                isSpoilerGated: store.isSpoilerGated(item),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => DetailScreen(item: item)),
                ),
                onToggleSave: () async {
                  final res = await store.toggleItemSaved(item.id);
                  if (res == null && context.mounted) {
                    await showRewardedUnlockSheet(
                      context,
                      perk: RewardedPerk.unlimitedSaves,
                    );
                  }
                },
              );
            },
            childCount: collected.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildPinsSlivers(
    BuildContext context,
    Vi6Store store,
    List<PersonalPin> pins,
  ) {
    if (pins.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _EmptyState(
            icon: Icons.push_pin_outlined,
            title: 'No personal pins yet',
            body:
                'Long-press anywhere on the Leonida map (or tap the Pin button) to drop unlimited color-coded pins with notes.',
            actionLabel: 'Open Map',
            onAction: () => store.setActiveTab(1),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        sliver: SliverList.separated(
          itemCount: pins.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, idx) {
            final pin = pins[idx];
            return _SavedRow(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: pin.color.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: pin.color, width: 1.4),
                ),
                child: Icon(Icons.location_pin, color: pin.color, size: 22),
              ),
              title: pin.title,
              subtitle: pin.note.isNotEmpty
                  ? pin.note
                  : 'Leonida (${(pin.x * 100).toStringAsFixed(0)}, ${(pin.y * 100).toStringAsFixed(0)})',
              onTap: () => store.focusOnMap(
                MapFocusRequest(x: pin.x, y: pin.y, pinId: pin.id),
              ),
              onRemove: () => store.deletePersonalPin(pin.id),
            );
          },
        ),
      ),
    ];
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Vi6Colors.vicePink : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? Colors.black : Vi6Colors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SavedRow extends StatelessWidget {
  const _SavedRow({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onRemove,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Vi6Colors.surfaceCard,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        onLongPress: onRemove,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Vi6Colors.border),
          ),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Vi6Colors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Vi6Colors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove',
                onPressed: onRemove,
                icon: const Icon(Icons.close_rounded,
                    size: 18, color: Vi6Colors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Vi6Colors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: Vi6Colors.border),
            ),
            child: Icon(icon, size: 34, color: Vi6Colors.vicePink),
          ),
          const SizedBox(height: 16),
          Text(
            title.toUpperCase(),
            style: Vi6Theme.display(24, letterSpacing: 1.3),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 13.5,
              height: 1.45,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: onAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: Vi6Colors.vicePink,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(actionLabel!,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ],
        ],
      ),
    );
  }
}
