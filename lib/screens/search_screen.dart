import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/vi6_widgets.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  CatalogCategory? _catFilter;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final q = _ctrl.text.trim();
    final items = store.searchItems(q, category: _catFilter);
    final cheats = _catFilter == null ? store.searchCheats(q) : const <CheatCode>[];
    final regions = _catFilter == null
        ? Vi6SeedData.regions
            .where((r) =>
                q.isEmpty ||
                r.name.toLowerCase().contains(q.toLowerCase()) ||
                r.tagline.toLowerCase().contains(q.toLowerCase()))
            .toList()
        : const <RegionInfo>[];

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _ctrl,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search all of Leonida…',
              suffixIcon: q.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () {
                        _ctrl.clear();
                        setState(() {});
                      },
                    )
                  : null,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                ChoiceChip(
                  selected: _catFilter == null,
                  label: const Text('All'),
                  onSelected: (_) => setState(() => _catFilter = null),
                ),
                const SizedBox(width: 8),
                for (final c in CatalogCategory.values) ...[
                  ChoiceChip(
                    selected: _catFilter == c,
                    label: Text(c.title),
                    onSelected: (_) => setState(() => _catFilter = c),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
              children: [
                if (items.isNotEmpty) ...[
                  Vi6SectionHeader(
                    title: 'Catalogue (${items.length})',
                  ),
                  const SizedBox(height: 8),
                  for (final item in items)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      leading: Vi6PinBadge(
                        pinAsset: item.pinAsset,
                        size: 38,
                        accentColor: item.category.accent,
                      ),
                      title: Text(item.name,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        '${item.category.title} • ${Vi6SeedData.regionById(item.regionId).name}',
                        style: const TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded,
                          color: Vi6Colors.textMuted),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => DetailScreen(item: item),
                        ),
                      ),
                    ),
                ],
                if (cheats.isNotEmpty && q.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Vi6SectionHeader(title: 'Cheat Codes (${cheats.length})'),
                  const SizedBox(height: 8),
                  for (final ch in cheats)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      leading: const CircleAvatar(
                        backgroundColor: Vi6Colors.surfaceHigh,
                        child: Icon(Icons.gamepad_rounded,
                            color: Vi6Colors.viceLavender, size: 18),
                      ),
                      title: Text(ch.title,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        ch.formattedCodeFor(store.platform),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Vi6Colors.oceanCyan, fontSize: 12),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        store.setActiveTab(2);
                      },
                    ),
                ],
                if (regions.isNotEmpty && q.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Vi6SectionHeader(title: 'Regions (${regions.length})'),
                  const SizedBox(height: 8),
                  for (final r in regions)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      leading: const CircleAvatar(
                        backgroundColor: Vi6Colors.surfaceHigh,
                        child: Icon(Icons.map_rounded,
                            color: Vi6Colors.viceMint, size: 18),
                      ),
                      title: Text(r.name,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        r.tagline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        store.focusOnMap(
                          MapFocusRequest(x: r.x, y: r.y, label: r.name),
                        );
                      },
                    ),
                ],
                if (items.isEmpty && cheats.isEmpty && regions.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 64),
                    child: Center(
                      child: Text(
                        'No results across Leonida.',
                        style: TextStyle(color: Vi6Colors.textMuted),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
