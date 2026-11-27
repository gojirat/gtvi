import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rate_prompt_dialog.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_ad_banner.dart';
import '../widgets/vi6_widgets.dart';
import 'share_card_screen.dart';

class CheatsScreen extends StatefulWidget {
  const CheatsScreen({super.key});

  @override
  State<CheatsScreen> createState() => _CheatsScreenState();
}

class _CheatsScreenState extends State<CheatsScreen> {
  static const _categories = ['All', 'Player', 'Wanted', 'Combat', 'Vehicles', 'World'];
  String _selectedCat = 'All';
  String _query = '';

  void _openHowCheatsWork() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Vi6Colors.border,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('HOW CHEATS WORK', style: Vi6Theme.display(26, letterSpacing: 1.4)),
            const SizedBox(height: 10),
            const Text(
              '• Cheats last until you restart the game, and none of them are saved with your progress.\n\n'
              '• Cheats switch trophies and achievements off for the current session — save manually before activating any code.\n\n'
              '• Switch between PlayStation 5 and Xbox Series X|S at the top of the screen to mirror every button prompt automatically.\n\n'
              '• Rockstar has published no official cheat codes for GTA 6 yet — every card carries its confidence grade and source disclosure.',
              style: TextStyle(
                color: Vi6Colors.textSecondary,
                fontSize: 13.5,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Vi6Colors.vicePink,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('GOT IT', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final cheats = store.searchCheats(_query, category: _selectedCat);

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Vi6Colors.bg,
            titleSpacing: 18,
            title: Text(l10n.cheatCodes,
                style: Vi6Theme.display(28, letterSpacing: 1.5)),
            actions: [
              IconButton(
                tooltip: l10n.howCheatsWork,
                onPressed: _openHowCheatsWork,
                icon: const Icon(Icons.info_outline_rounded,
                    color: Vi6Colors.textSecondary),
              ),
              const SizedBox(width: 6),
            ],
          ),

          // Platform Toggle (PS5 / Xbox Series X|S) + Search
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Vi6Colors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Vi6Colors.border),
                    ),
                    child: Row(
                      children: [
                        for (final plat in CheatPlatform.values)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => store.setPlatform(plat),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: store.platform == plat
                                      ? (plat == CheatPlatform.ps5
                                          ? Vi6Colors.oceanCyan
                                          : Vi6Colors.leonidaGreen)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    plat.fullLabel,
                                    style: TextStyle(
                                      color: store.platform == plat
                                          ? Colors.black
                                          : Vi6Colors.textSecondary,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: l10n.searchCheatsHint,
                      prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Category Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final cat = _categories[idx];
                  final selected = cat == _selectedCat;
                  return ChoiceChip(
                    selected: selected,
                    label: Text(cat),
                    onSelected: (_) => setState(() => _selectedCat = cat),
                    selectedColor: Vi6Colors.vicePink.withValues(alpha: 0.24),
                    labelStyle: TextStyle(
                      color: selected ? Vi6Colors.vicePink : Vi6Colors.textSecondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  );
                },
              ),
            ),
          ),

          // Trophy Footnote Banner
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Vi6Colors.sunsetGold.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Vi6Colors.sunsetGold.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.emoji_events_outlined,
                        color: Vi6Colors.sunsetGold, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.trophyFootnote,
                        style: const TextStyle(
                          color: Vi6Colors.sunsetGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Non-intrusive Geo-Routed Banner (AdMob <-> Yandex fallback)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Vi6AdBanner(),
            ),
          ),

          // Cheat Cards
          if (cheats.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No cheat codes match your search.',
                  style: TextStyle(color: Vi6Colors.textMuted),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 110),
              sliver: SliverList.separated(
                itemCount: cheats.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, idx) => _CheatCard(
                  cheat: cheats[idx],
                  platform: store.platform,
                  isSaved: store.isCheatSaved(cheats[idx].id),
                  onToggleSave: () async {
                    final res = await store.toggleCheatSaved(cheats[idx].id);
                    if (res == null && context.mounted) {
                      await showRewardedUnlockSheet(
                        context,
                        perk: RewardedPerk.unlimitedSaves,
                      );
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CheatCard extends StatefulWidget {
  const _CheatCard({
    required this.cheat,
    required this.platform,
    required this.isSaved,
    required this.onToggleSave,
  });

  final CheatCode cheat;
  final CheatPlatform platform;
  final bool isSaved;
  final VoidCallback onToggleSave;

  @override
  State<_CheatCard> createState() => _CheatCardState();
}

class _CheatCardState extends State<_CheatCard> {
  bool _expanded = false;

  Future<void> _copyCode() async {
    final store = Vi6Scope.of(context);
    final code = widget.cheat.formattedCodeFor(widget.platform);
    final payload = '${widget.cheat.title} (${widget.platform.shortLabel}): $code';
    await Clipboard.setData(ClipboardData(text: payload));
    await store.recordPositiveAction();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${widget.cheat.title} (${widget.platform.shortLabel})')),
    );
    if (store.consumePendingRatePrompt()) {
      await showVi6RateDialog(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.cheat;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Vi6Colors.surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: widget.isSaved
              ? Vi6Colors.vicePink.withValues(alpha: 0.5)
              : Vi6Colors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          c.category.toUpperCase(),
                          style: const TextStyle(
                            color: Vi6Colors.oceanCyan,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Vi6ConfidencePill(label: c.confidence),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      c.title,
                      style: const TextStyle(
                        color: Vi6Colors.textPrimary,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Share card',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ShareCardScreen.cheat(
                      cheat: c,
                      platform: widget.platform,
                    ),
                  ),
                ),
                icon: const Icon(Icons.style_outlined,
                    size: 20, color: Vi6Colors.textSecondary),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: widget.isSaved ? 'Remove bookmark' : 'Save cheat',
                onPressed: widget.onToggleSave,
                icon: Icon(
                  widget.isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  size: 21,
                  color: widget.isSaved
                      ? Vi6Colors.vicePink
                      : Vi6Colors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            c.effect,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),

          // Code Well
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Vi6Colors.bg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Vi6Colors.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Vi6ButtonSequence(
                  tokens: c.sequenceFor(widget.platform),
                  platform: widget.platform,
                ),
                if (c.phoneNumber != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.phone_in_talk_rounded,
                          size: 14, color: Vi6Colors.viceMint),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'In-game phone: ${c.phoneNumber}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Vi6Colors.viceMint,
                            fontSize: 12,
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          if (c.caution != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded,
                    size: 15, color: Vi6Colors.sunsetGold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    c.caution!,
                    style: const TextStyle(
                      color: Vi6Colors.sunsetGold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 10),
          Row(
            children: [
              TextButton.icon(
                onPressed: _copyCode,
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copy sequence'),
                style: TextButton.styleFrom(
                  foregroundColor: Vi6Colors.oceanCyan,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => setState(() => _expanded = !_expanded),
                icon: Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 18,
                ),
                label: const Text('Details'),
                style: TextButton.styleFrom(
                  foregroundColor: Vi6Colors.textSecondary,
                ),
              ),
            ],
          ),

          if (_expanded) ...[
            const Divider(height: 16),
            if (c.unlockSteps.isNotEmpty) ...[
              const Text(
                'TIPS',
                style: TextStyle(
                  color: Vi6Colors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              for (final step in c.unlockSteps)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• $step',
                    style: const TextStyle(
                      color: Vi6Colors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
            ],
            Text(
              'Source: ${c.sourceTitle}',
              style: const TextStyle(
                color: Vi6Colors.textPrimary,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              c.sourceNote,
              style: const TextStyle(
                color: Vi6Colors.textMuted,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
