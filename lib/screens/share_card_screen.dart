import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/seed_data.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';

/// GTA VI collectible foil Share Card screen for any catalog item or cheat code.
class ShareCardScreen extends StatefulWidget {
  const ShareCardScreen.item({
    super.key,
    required CatalogItem this.item,
    this.collected = false,
  })  : cheat = null,
        platform = CheatPlatform.ps5;

  const ShareCardScreen.cheat({
    super.key,
    required CheatCode this.cheat,
    required this.platform,
  })  : item = null,
        collected = false;

  final CatalogItem? item;
  final bool collected;
  final CheatCode? cheat;
  final CheatPlatform platform;

  @override
  State<ShareCardScreen> createState() => _ShareCardScreenState();
}

class _ShareCardScreenState extends State<ShareCardScreen> {
  int _finishIdx = 0;

  static const _finishes = [
    ('Vice Sunset', [Color(0xFF2B133D), Color(0xFF140B1F), Color(0xFF0A0B0D)], Vi6Colors.vicePink),
    ('Ocean Neon', [Color(0xFF0A2438), Color(0xFF0B1424), Color(0xFF0A0B0D)], Vi6Colors.oceanCyan),
    ('Sunset Gold', [Color(0xFF33240C), Color(0xFF181108), Color(0xFF0A0B0D)], Vi6Colors.sunsetGold),
  ];

  Future<void> _copySummary() async {
    final text = widget.item != null
        ? '${widget.item!.name} — ${widget.item!.subtitle} (${Vi6SeedData.regionById(widget.item!.regionId).name}) • VI6 Companion'
        : '${widget.cheat!.title} (${widget.platform.shortLabel}): ${widget.cheat!.formattedCodeFor(widget.platform)} • VI6 Companion';
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share card summary copied to clipboard!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final foilUnlocked = store.isPerkUnlocked(RewardedPerk.foilShareCards);
    final finish = _finishes[_finishIdx];
    final accent = finish.$3;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      appBar: AppBar(
        title: Text(l10n.shareCard,
            style: Vi6Theme.display(26, letterSpacing: 1.5)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            children: [
              // Finish Picker (Vice Sunset free; Ocean Neon & Sunset Gold unlockable with 3 rewarded videos)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (int i = 0; i < _finishes.length; i++)
                    ChoiceChip(
                      selected: _finishIdx == i,
                      avatar: i > 0 && !foilUnlocked
                          ? const Icon(Icons.play_circle_outline_rounded,
                              size: 15, color: Vi6Colors.sunsetGold)
                          : null,
                      label: Text(_finishes[i].$1),
                      selectedColor: _finishes[i].$3.withValues(alpha: 0.24),
                      onSelected: (_) async {
                        if (i > 0 && !foilUnlocked) {
                          final ok = await showRewardedUnlockSheet(
                            context,
                            perk: RewardedPerk.foilShareCards,
                          );
                          if (!ok || !mounted) return;
                        }
                        setState(() => _finishIdx = i);
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),

              // Collectible Card Stage
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 0.72,
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: finish.$2,
                        ),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.75),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.25),
                            blurRadius: 28,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: widget.item != null
                          ? _ItemCardFace(
                              item: widget.item!,
                              collected: widget.collected,
                              accent: accent,
                            )
                          : _CheatCardFace(
                              cheat: widget.cheat!,
                              platform: widget.platform,
                              accent: accent,
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: Vi6Colors.viceGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _copySummary,
                    icon: const Icon(Icons.share_rounded, color: Colors.black),
                    label: Text(
                      'COPY & SHARE CARD',
                      style: Vi6Theme.display(20, color: Colors.black, letterSpacing: 1.5),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemCardFace extends StatelessWidget {
  const _ItemCardFace({
    required this.item,
    required this.collected,
    required this.accent,
  });

  final CatalogItem item;
  final bool collected;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final region = Vi6SeedData.regionById(item.regionId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Vi6Wordmark(height: 24),
            const Spacer(),
            if (item.wantedStars > 0)
              Row(
                children: List.generate(
                  item.wantedStars.clamp(0, 5),
                  (_) => const Icon(Icons.star_rounded,
                      size: 15, color: Vi6Colors.sunsetGold),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (item.imageAsset != null)
                  Image.asset(item.imageAsset!, fit: BoxFit.cover)
                else
                  Container(
                    color: Colors.black.withValues(alpha: 0.45),
                    child: Center(
                      child: Vi6PinBadge(
                        pinAsset: item.pinAsset,
                        size: 72,
                        accentColor: accent,
                      ),
                    ),
                  ),
                if (collected)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Vi6Colors.leonidaGreen,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        item.category.collectedLabel.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          item.category.title.toUpperCase(),
          style: TextStyle(
            color: accent,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Vi6Theme.display(28, letterSpacing: 1.2),
        ),
        Text(
          '${item.subtitle} • ${region.name}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 12),
        ),
        const SizedBox(height: 10),
        if (item.stats.isNotEmpty)
          for (final e in item.stats.entries.take(3))
            Vi6StatBar(label: e.key, value: e.value, accent: accent)
        else
          Text(
            item.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        const Spacer(),
        const Divider(height: 14),
        const Text(
          'Created with VI6 — GTA 6 Cheats & Map Guide',
          style: TextStyle(color: Vi6Colors.textMuted, fontSize: 10.5),
        ),
      ],
    );
  }
}

class _CheatCardFace extends StatelessWidget {
  const _CheatCardFace({
    required this.cheat,
    required this.platform,
    required this.accent,
  });

  final CheatCode cheat;
  final CheatPlatform platform;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Vi6Wordmark(height: 24),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: accent),
              ),
              child: Text(
                platform.fullLabel,
                style: TextStyle(
                  color: accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'CHEAT CODE • ${cheat.category.toUpperCase()}',
          style: TextStyle(
            color: accent,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          cheat.title,
          style: Vi6Theme.display(32, letterSpacing: 1.2, height: 1.05),
        ),
        const SizedBox(height: 10),
        Text(
          cheat.effect,
          style: const TextStyle(
            color: Vi6Colors.textSecondary,
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accent.withValues(alpha: 0.4)),
          ),
          child: Vi6ButtonSequence(
            tokens: cheat.sequenceFor(platform),
            platform: platform,
          ),
        ),
        if (cheat.phoneNumber != null) ...[
          const SizedBox(height: 12),
          Text(
            'Dial: ${cheat.phoneNumber}',
            style: const TextStyle(
              color: Vi6Colors.viceMint,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
        const Spacer(),
        const Divider(height: 14),
        const Text(
          'Created with VI6 — GTA 6 Cheats & Map Guide',
          style: TextStyle(color: Vi6Colors.textMuted, fontSize: 10.5),
        ),
      ],
    );
  }
}
