import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';
import 'detail_screen.dart';

class CollectionListScreen extends StatefulWidget {
  const CollectionListScreen({super.key, required this.category});
  final CatalogCategory category;

  @override
  State<CollectionListScreen> createState() => _CollectionListScreenState();
}

class _CollectionListScreenState extends State<CollectionListScreen> {
  String _query = '';
  String _sort = 'default'; // default | az | collected
  bool _onlyUncollected = false;

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    var items = store.searchItems(_query, category: widget.category);

    if (_onlyUncollected) {
      items = items.where((i) => !store.isItemCollected(i.id)).toList();
    }

    if (_sort == 'az') {
      items.sort((a, b) => a.name.compareTo(b.name));
    } else if (_sort == 'collected') {
      items.sort((a, b) {
        final ac = store.isItemCollected(a.id) ? 0 : 1;
        final bc = store.isItemCollected(b.id) ? 0 : 1;
        return ac != bc ? ac.compareTo(bc) : a.name.compareTo(b.name);
      });
    }

    final isGuideList = widget.category == CatalogCategory.guides;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      appBar: AppBar(
        title: Row(
          children: [
            Vi6PinBadge(
              pinAsset: widget.category.pinAsset,
              size: 30,
              accentColor: widget.category.accent,
            ),
            const SizedBox(width: 10),
            Text(
              widget.category.title.toUpperCase(),
              style: Vi6Theme.display(25, letterSpacing: 1.4),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort_rounded),
            color: Vi6Colors.surfaceHigh,
            onSelected: (v) => setState(() => _sort = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'default', child: Text('Featured Order')),
              PopupMenuItem(value: 'az', child: Text('Name (A–Z)')),
              PopupMenuItem(value: 'collected', child: Text('Collected First')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Filter ${widget.category.title.toLowerCase()}…',
                      prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: _onlyUncollected,
                  label: const Text('Remaining'),
                  onSelected: (v) => setState(() => _onlyUncollected = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'No entries match this filter.',
                      style: TextStyle(color: Vi6Colors.textMuted),
                    ),
                  )
                : isGuideList
                    ? ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 6, 16, 30),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, idx) {
                          final item = items[idx];
                          return _GuideRowCard(
                            item: item,
                            isRead: store.isItemCollected(item.id),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DetailScreen(item: item),
                              ),
                            ),
                          );
                        },
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 6, 16, 30),
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.78,
                        ),
                        itemBuilder: (context, idx) {
                          final item = items[idx];
                          return Vi6CatalogCard(
                            item: item,
                            isSaved: store.isItemSaved(item.id),
                            isCollected: store.isItemCollected(item.id),
                            isSpoilerGated: store.isSpoilerGated(item),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DetailScreen(item: item),
                              ),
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
                      ),
          ),
        ],
      ),
    );
  }
}

class _GuideRowCard extends StatelessWidget {
  const _GuideRowCard({
    required this.item,
    required this.isRead,
    required this.onTap,
  });

  final CatalogItem item;
  final bool isRead;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final region = Vi6SeedData.regionById(item.regionId);
    return Material(
      color: Vi6Colors.surfaceCard,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isRead
                  ? Vi6Colors.leonidaGreen.withValues(alpha: 0.5)
                  : Vi6Colors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Vi6PinBadge(
                    pinAsset: item.pinAsset,
                    size: 38,
                    accentColor: Vi6Colors.oceanCyan,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            color: Vi6Colors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${item.subtitle} • ${region.name}',
                          style: const TextStyle(
                            color: Vi6Colors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isRead)
                    const Icon(Icons.check_circle_rounded,
                        color: Vi6Colors.leonidaGreen, size: 20),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                item.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Vi6Colors.textSecondary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
