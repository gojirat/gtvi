import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rate_prompt_dialog.dart';
import '../widgets/vi6_ad_banner.dart';
import '../widgets/vi6_widgets.dart';
import 'collection_list_screen.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _carouselCtrl = PageController(viewportFraction: 0.9);
  int _slideIndex = 0;

  @override
  void dispose() {
    _carouselCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    if (store.consumePendingRatePrompt()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showVi6RateDialog(context);
      });
    }
    final l10n = AppLocalizations.of(context)!;
    final featured = Vi6SeedData.items.where((i) => i.isFeatured).toList();
    final majorRegions =
        Vi6SeedData.regions.where((r) => r.type == 'region').toList();

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Vi6Colors.bg,
            titleSpacing: 18,
            title: Row(
              children: [
                const Vi6Wordmark(height: 30),
                const SizedBox(width: 10),
                Text(
                  l10n.leonidaGuide,
                  style: const TextStyle(
                    color: Vi6Colors.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.8,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Search Leonida',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SearchScreen()),
                ),
                icon: const Icon(Icons.search_rounded, color: Vi6Colors.textPrimary),
              ),
              const SizedBox(width: 6),
            ],
          ),

          // Search Bar Trigger
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 16),
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SearchScreen()),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  decoration: BoxDecoration(
                    color: Vi6Colors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Vi6Colors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: Vi6Colors.textMuted, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.searchPlaceholder,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 13.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Featured Carousel
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(
                  height: 214,
                  child: PageView.builder(
                    controller: _carouselCtrl,
                    itemCount: featured.length,
                    onPageChanged: (i) => setState(() => _slideIndex = i),
                    itemBuilder: (context, idx) {
                      final item = featured[idx];
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: _FeaturedSlide(
                          item: item,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(item: item),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(featured.length, (i) {
                    final active = i == _slideIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: active ? 20 : 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: active ? Vi6Colors.vicePink : Vi6Colors.border,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Progress Summary Strip
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Vi6Colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Vi6Colors.border),
                ),
                child: Row(
                  children: [
                    _QuickStat(
                      label: l10n.collected,
                      value: '${store.collectedItemIds.length}/${store.totalCatalogCount}',
                      color: Vi6Colors.leonidaGreen,
                      onTap: () => store.setActiveTab(3),
                    ),
                    _VertDiv(),
                    _QuickStat(
                      label: l10n.saved,
                      value: '${store.totalSavedCount}',
                      color: Vi6Colors.vicePink,
                      onTap: () => store.setActiveTab(3),
                    ),
                    _VertDiv(),
                    _QuickStat(
                      label: l10n.myPins,
                      value: '${store.personalPins.length}',
                      color: Vi6Colors.oceanCyan,
                      onTap: () => store.setActiveTab(1),
                    ),
                    _VertDiv(),
                    _QuickStat(
                      label: l10n.chapter,
                      value: 'Ch.${store.storyChapter}',
                      color: Vi6Colors.sunsetGold,
                      onTap: () => store.setActiveTab(4),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Regions Horizontal Strip
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
              child: Vi6SectionHeader(
                title: l10n.exploreLeonida,
                subtitle: l10n.exploreLeonidaSub,
                trailing: TextButton(
                  onPressed: () => store.setActiveTab(1),
                  child: Text(l10n.openMap,
                      style: const TextStyle(color: Vi6Colors.oceanCyan)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 92,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: majorRegions.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final r = majorRegions[index];
                  return GestureDetector(
                    onTap: () => store.focusOnMap(
                      MapFocusRequest(x: r.x, y: r.y, label: r.name),
                    ),
                    child: Container(
                      width: 174,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Vi6Colors.surfaceHigh,
                            Vi6Colors.surfaceCard,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Vi6Colors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.explore_rounded,
                                  size: 15, color: Vi6Colors.viceMint),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  r.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Vi6Colors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Expanded(
                            child: Text(
                              r.tagline,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Vi6Colors.textSecondary,
                                fontSize: 11.5,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Non-intrusive StoreKit Geo-Routed Banner (AdMob <-> Yandex fallback)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Vi6AdBanner(),
            ),
          ),

          // Full Catalogue Categories Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 12),
              child: Vi6SectionHeader(
                title: l10n.catalogue,
                subtitle: l10n.catalogueSub,
              ),
            ),
          ),

          // Category Grid (responsive 2-col on phone, 3-col on tablet/duo)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 110),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.crossAxisExtent >= 620 ? 3 : 2;
                return SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final cat = CatalogCategory.values[index];
                      final count = store.itemsForCategory(cat).length;
                      final collected = store
                          .itemsForCategory(cat)
                          .where((i) => store.isItemCollected(i.id))
                          .length;
                      return _CategoryTile(
                        category: cat,
                        count: count,
                        collected: collected,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => CollectionListScreen(category: cat),
                          ),
                        ),
                      );
                    },
                    childCount: CatalogCategory.values.length,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: cols == 3 ? 1.65 : 1.42,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedSlide extends StatelessWidget {
  const _FeaturedSlide({required this.item, required this.onTap});
  final CatalogItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = item.category.accent;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: BoxDecoration(
            color: Vi6Colors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: accent.withValues(alpha: 0.45)),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (item.imageAsset != null)
                Image.asset(item.imageAsset!, fit: BoxFit.cover)
              else
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [accent.withValues(alpha: 0.25), Vi6Colors.bgElevated],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Vi6PinBadge(
                      pinAsset: item.pinAsset,
                      size: 74,
                      accentColor: accent,
                    ),
                  ),
                ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.12),
                      Colors.black.withValues(alpha: 0.90),
                    ],
                    stops: const [0.25, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: accent.withValues(alpha: 0.6)),
                  ),
                  child: Text(
                    'FEATURED • ${item.category.title.toUpperCase()}',
                    style: TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Vi6Theme.display(26, letterSpacing: 1.2),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Vi6Colors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  const _QuickStat({
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Text(
              value,
              style: Vi6Theme.display(20, color: color, letterSpacing: 1.0),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _VertDiv extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: Vi6Colors.border);
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.count,
    required this.collected,
    required this.onTap,
  });

  final CatalogCategory category;
  final int count;
  final int collected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = category.accent;
    return Material(
      color: Vi6Colors.surfaceCard,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Vi6Colors.border),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: 0.10),
                Vi6Colors.surfaceCard,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Vi6PinBadge(
                    pinAsset: category.pinAsset,
                    size: 36,
                    accentColor: accent,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Vi6Colors.surfaceHigh,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      '$count',
                      style: TextStyle(
                        color: accent,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                category.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Vi6Colors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                collected > 0 ? '$collected of $count tracked' : 'Tap to browse',
                style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
