import 'package:flutter/material.dart';
import '../ads/ad_config.dart';
import '../l10n/generated/app_localizations.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';

String perkTitle(AppLocalizations l10n, RewardedPerk perk) {
  return switch (perk) {
    RewardedPerk.unlimitedSaves => l10n.perkUnlimitedSavesTitle,
    RewardedPerk.unlimitedPins => l10n.perkUnlimitedPinsTitle,
    RewardedPerk.foilShareCards => l10n.perkShareCardsTitle,
    RewardedPerk.proMapTools => l10n.perkMapFiltersTitle,
  };
}

String perkDesc(AppLocalizations l10n, RewardedPerk perk) {
  return switch (perk) {
    RewardedPerk.unlimitedSaves => l10n.perkUnlimitedSavesDesc,
    RewardedPerk.unlimitedPins => l10n.perkUnlimitedPinsDesc,
    RewardedPerk.foilShareCards => l10n.perkShareCardsDesc,
    RewardedPerk.proMapTools => l10n.perkMapFiltersDesc,
  };
}

IconData perkIcon(RewardedPerk perk) {
  return switch (perk) {
    RewardedPerk.unlimitedSaves => Icons.bookmark_added_rounded,
    RewardedPerk.unlimitedPins => Icons.push_pin_rounded,
    RewardedPerk.foilShareCards => Icons.style_rounded,
    RewardedPerk.proMapTools => Icons.layers_rounded,
  };
}

/// Policy-compliant opt-in 3-video Rewarded Unlock Bottom Sheet.
/// - Explicit user tap required for each video (never auto-chains).
/// - Saves progress immediately after every single completed video (0/3 -> 1/3 -> 2/3 -> 3/3).
/// - Uses StoreKit Geo-Routing + Sequential Fallback (AdMob <-> Yandex).
Future<bool> showRewardedUnlockSheet(
  BuildContext context, {
  required RewardedPerk perk,
}) async {
  final store = Vi6Scope.of(context);
  if (store.isPerkUnlocked(perk)) return true;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Vi6Colors.bgElevated,
    builder: (ctx) => _RewardedUnlockSheetBody(perk: perk),
  );
  return store.isPerkUnlocked(perk);
}

class _RewardedUnlockSheetBody extends StatefulWidget {
  const _RewardedUnlockSheetBody({required this.perk});
  final RewardedPerk perk;

  @override
  State<_RewardedUnlockSheetBody> createState() => _RewardedUnlockSheetBodyState();
}

class _RewardedUnlockSheetBodyState extends State<_RewardedUnlockSheetBody> {
  bool _loading = false;
  String? _statusMessage;

  Future<void> _watchOneVideo() async {
    if (_loading) return;
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _loading = true;
      _statusMessage = l10n.loadingAd;
    });

    final outcome = await store.watchVideoForPerk(widget.perk);
    if (!mounted) return;

    final watched = store.videosWatchedFor(widget.perk);
    final unlocked = store.isPerkUnlocked(widget.perk);

    setState(() {
      _loading = false;
      if (outcome.rewardEarned) {
        _statusMessage = unlocked
            ? l10n.perkUnlockedToast
            : l10n.videoProgressSaved(watched, AdConfig.videosRequiredPerUnlock);
      } else {
        _statusMessage = l10n.adUnavailable;
      }
    });

    if (unlocked && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.perkUnlockedToast)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final watched = store.videosWatchedFor(widget.perk);
    final remaining = store.videosRemainingFor(widget.perk);
    final unlocked = store.isPerkUnlocked(widget.perk);
    final geo = store.adGeo;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: Vi6Colors.vicePink.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  perkIcon(widget.perk),
                  color: Vi6Colors.vicePink,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      perkTitle(l10n, widget.perk),
                      style: const TextStyle(
                        color: Vi6Colors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      perkDesc(l10n, widget.perk),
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
          const SizedBox(height: 16),

          // 3-Step Visual Progress Bar (0/3 -> 3/3)
          Row(
            children: List.generate(AdConfig.videosRequiredPerUnlock, (i) {
              final done = i < watched;
              return Expanded(
                child: Container(
                  height: 8,
                  margin: EdgeInsets.only(
                    right: i == AdConfig.videosRequiredPerUnlock - 1 ? 0 : 8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: done ? Vi6Colors.leonidaGreen : Vi6Colors.surfaceHigh,
                    border: Border.all(
                      color: done ? Vi6Colors.leonidaGreen : Vi6Colors.border,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),

          if (widget.perk.freeLimit > 0 && !unlocked)
            Text(
              l10n.freeLimitReachedBody(widget.perk.freeLimit, remaining),
              style: const TextStyle(
                color: Vi6Colors.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            )
          else
            Text(
              l10n.rewardedUnlocksSub,
              style: const TextStyle(
                color: Vi6Colors.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),

          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: Vi6Colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Vi6Colors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_user_outlined,
                    size: 16, color: Vi6Colors.viceMint),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.adPolicyNotice,
                    style: const TextStyle(
                      color: Vi6Colors.textSecondary,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (geo != null) ...[
            const SizedBox(height: 8),
            Text(
              '${l10n.adRoutingLabel}: ${geo.routeSummary}',
              style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 11),
            ),
          ],

          if (_statusMessage != null) ...[
            const SizedBox(height: 10),
            Text(
              _statusMessage!,
              style: TextStyle(
                color: unlocked ? Vi6Colors.leonidaGreen : Vi6Colors.sunsetGold,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],

          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: unlocked ? null : Vi6Colors.viceGradient,
                color: unlocked ? Vi6Colors.leonidaGreen : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ElevatedButton.icon(
                onPressed: _loading || unlocked ? null : _watchOneVideo,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.black,
                        ),
                      )
                    : Icon(
                        unlocked
                            ? Icons.check_circle_rounded
                            : Icons.play_circle_fill_rounded,
                        color: Colors.black,
                      ),
                label: Text(
                  unlocked
                      ? l10n.unlockedPermanently.toUpperCase()
                      : l10n.watchVideoProgress(
                          watched,
                          AdConfig.videosRequiredPerUnlock,
                        ),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  disabledBackgroundColor: Colors.transparent,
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
    );
  }
}
