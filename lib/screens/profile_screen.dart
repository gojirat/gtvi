import 'package:flutter/material.dart';
import '../ads/ad_config.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rate_prompt_dialog.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';
import 'submit_spawn_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _editDisplayName(BuildContext context, Vi6Store store) {
    final l10n = AppLocalizations.of(context)!;
    final ctrl = TextEditingController(text: store.displayName);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PLAYER NAME', style: Vi6Theme.display(24)),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'Enter display name'),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  store.setDisplayName(ctrl.text);
                  Navigator.of(ctx).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Vi6Colors.vicePink,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(l10n.save,
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openLanguagePicker(BuildContext context, Vi6Store store) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.72,
        maxChildSize: 0.9,
        minChildSize: 0.45,
        expand: false,
        builder: (_, scrollCtrl) => Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Vi6Colors.border,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Row(
                children: [
                  Text(l10n.language.toUpperCase(), style: Vi6Theme.display(26)),
                  const Spacer(),
                  Text(
                    '20 Locales',
                    style: const TextStyle(color: Vi6Colors.viceMint, fontSize: 12),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: scrollCtrl,
                itemCount: Vi6Store.supportedLanguageOptions.length,
                itemBuilder: (_, idx) {
                  final opt = Vi6Store.supportedLanguageOptions[idx];
                  final selected = store.localeCode == opt.code;
                  return ListTile(
                    title: Text(
                      opt.code == null ? l10n.systemDefault : opt.nativeName,
                      style: TextStyle(
                        color: selected
                            ? Vi6Colors.vicePink
                            : Vi6Colors.textPrimary,
                        fontWeight:
                            selected ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      opt.regionTag,
                      style: const TextStyle(
                          color: Vi6Colors.textMuted, fontSize: 12),
                    ),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded,
                            color: Vi6Colors.vicePink)
                        : null,
                    onTap: () {
                      store.setLocaleCode(opt.code);
                      Navigator.of(ctx).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmWipe(BuildContext context, Vi6Store store) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Vi6Colors.surfaceHigh,
        title: Text(l10n.resetLocalData),
        content: const Text(
          'This clears your saved bookmarks, collection progress, personal pins, and local spawn submissions on this device. Your earned video unlocks remain safe.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              await store.wipeAllLocalData();
              if (ctx.mounted) Navigator.of(ctx).pop();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Local progress cleared')),
                );
              }
            },
            child: const Text('Reset',
                style: TextStyle(color: Vi6Colors.wantedRed)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final geo = store.adGeo;

    final currentLangName = Vi6Store.supportedLanguageOptions
        .firstWhere(
          (o) => o.code == store.localeCode,
          orElse: () => Vi6Store.supportedLanguageOptions.first,
        )
        .nativeName;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Vi6Colors.bg,
            titleSpacing: 18,
            title: Text(l10n.profileAndSettings,
                style: Vi6Theme.display(28, letterSpacing: 1.5)),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 110),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Profile Identity Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Vi6Colors.vicePink.withValues(alpha: 0.16),
                        Vi6Colors.surfaceCard,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Vi6Colors.vicePink.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/images/icon.png',
                              width: 52,
                              height: 52,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  store.displayName,
                                  style: const TextStyle(
                                    color: Vi6Colors.textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  'Zero IAP • Free Rewarded Video Unlocks',
                                  style: TextStyle(
                                    color: Vi6Colors.viceMint,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit name',
                            onPressed: () => _editDisplayName(context, store),
                            icon: const Icon(Icons.edit_outlined,
                                color: Vi6Colors.textSecondary, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _StatBox(
                            value: '${store.collectedItemIds.length}',
                            label: l10n.collected,
                            color: Vi6Colors.leonidaGreen,
                          ),
                          const SizedBox(width: 8),
                          _StatBox(
                            value: '${store.totalSavedCount}',
                            label: l10n.saved,
                            color: Vi6Colors.vicePink,
                          ),
                          const SizedBox(width: 8),
                          _StatBox(
                            value: '${store.personalPins.length}',
                            label: l10n.myPins,
                            color: Vi6Colors.oceanCyan,
                          ),
                          const SizedBox(width: 8),
                          _StatBox(
                            value: '${store.submittedSpawns.length}',
                            label: 'Spawns',
                            color: Vi6Colors.sunsetGold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // Free Feature Unlocks Hub (Watch 3 Optional Videos -> Permanent Unlock)
                Vi6SectionHeader(
                  title: l10n.rewardedUnlocksTitle,
                  subtitle: l10n.rewardedUnlocksSub,
                ),
                const SizedBox(height: 10),
                _SettingCard(
                  children: [
                    for (int i = 0; i < RewardedPerk.values.length; i++) ...[
                      if (i > 0) const Divider(height: 12),
                      _PerkUnlockRow(perk: RewardedPerk.values[i]),
                    ],
                    const Divider(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.alt_route_rounded,
                            size: 16, color: Vi6Colors.oceanCyan),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${l10n.adRoutingLabel}: ${geo?.routeSummary ?? 'Resolving…'}',
                            style: const TextStyle(
                              color: Vi6Colors.textMuted,
                              fontSize: 11.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 22),
                Vi6SectionHeader(
                  title: l10n.gameSetup,
                  subtitle: 'Personalises cheats, spoiler gates, language, and edition labels',
                ),
                const SizedBox(height: 12),

                // Language & Game Setup Card
                _SettingCard(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.translate_rounded,
                          color: Vi6Colors.vicePink),
                      title: Text(l10n.language),
                      subtitle: Text(
                        store.localeCode == null
                            ? l10n.systemDefault
                            : currentLangName,
                        style: const TextStyle(
                            color: Vi6Colors.oceanCyan, fontSize: 12.5),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _openLanguagePicker(context, store),
                    ),
                    const Divider(height: 20),
                    _SettingLabel(l10n.consoleController),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (final plat in CheatPlatform.values)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: plat == CheatPlatform.ps5 ? 8 : 0,
                              ),
                              child: _SegmentPill(
                                label: plat.fullLabel,
                                selected: store.platform == plat,
                                color: plat == CheatPlatform.ps5
                                    ? Vi6Colors.oceanCyan
                                    : Vi6Colors.leonidaGreen,
                                onTap: () => store.setPlatform(plat),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const Divider(height: 24),
                    _SettingLabel(l10n.editionOwned),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (final ed in GameEdition.values)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: ed == GameEdition.standard ? 8 : 0,
                              ),
                              child: _SegmentPill(
                                label: ed.fullLabel,
                                selected: store.edition == ed,
                                color: Vi6Colors.sunsetGold,
                                onTap: () => store.setEdition(ed),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const Divider(height: 24),
                    _SettingLabel(l10n.protagonistPref),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (final pref in ProtagonistPref.values)
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: pref != ProtagonistPref.lucia ? 8 : 0,
                              ),
                              child: _SegmentPill(
                                label: pref.shortLabel,
                                selected: store.protagonist == pref,
                                color: Vi6Colors.vicePink,
                                onTap: () => store.setProtagonist(pref),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Story Progress & Spoiler Shield
                _SettingCard(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _SettingLabel(l10n.storyProgress),
                              const SizedBox(height: 2),
                              Text(
                                'Missions up to Chapter ${store.storyChapter} show without a spoiler warning.',
                                style: const TextStyle(
                                  color: Vi6Colors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: store.storyChapter > 1
                                  ? () => store.setStoryChapter(store.storyChapter - 1)
                                  : null,
                              icon: const Icon(Icons.remove_circle_outline_rounded),
                            ),
                            Text(
                              'CH ${store.storyChapter}',
                              style: Vi6Theme.display(22, color: Vi6Colors.sunsetGold),
                            ),
                            IconButton(
                              onPressed: store.storyChapter < 6
                                  ? () => store.setStoryChapter(store.storyChapter + 1)
                                  : null,
                              icon: const Icon(Icons.add_circle_outline_rounded),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        l10n.alwaysRevealSpoilers,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text(
                        'Skip the warning on story entries past your chapter',
                        style: TextStyle(
                          color: Vi6Colors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      activeThumbColor: Vi6Colors.vicePink,
                      value: store.alwaysRevealSpoilers,
                      onChanged: store.setAlwaysRevealSpoilers,
                    ),
                  ],
                ),

                const SizedBox(height: 22),
                Vi6SectionHeader(title: l10n.communitySpawns),
                const SizedBox(height: 10),
                _SettingCard(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.add_location_alt_rounded,
                          color: Vi6Colors.oceanCyan),
                      title: Text(l10n.submitSpawn),
                      subtitle: const Text(
                        'Pin a new spawn directly onto your Leonida map',
                        style: TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () async {
                        if (!store.isPerkUnlocked(RewardedPerk.proMapTools)) {
                          final ok = await showRewardedUnlockSheet(
                            context,
                            perk: RewardedPerk.proMapTools,
                          );
                          if (!ok || !context.mounted) return;
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SubmitSpawnScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.list_alt_rounded,
                          color: Vi6Colors.viceMint),
                      title: Text(l10n.mySubmissions),
                      subtitle: Text(
                        '${store.submittedSpawns.length} custom spawns added',
                        style: const TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const MySubmissionsScreen(),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),
                Vi6SectionHeader(title: l10n.appAndData),
                const SizedBox(height: 10),
                _SettingCard(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.star_rounded,
                          color: Vi6Colors.sunsetGold),
                      title: Text(l10n.rateMenuLabel),
                      subtitle: const Text(
                        'App Store ID: 6840161693 • Google Play: gtvi.guide',
                        style: TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => showVi6RateDialog(context),
                    ),
                    const Divider(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.play_circle_outline_rounded,
                          color: Vi6Colors.viceLavender),
                      title: Text(l10n.replayTour),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => store.replayOnboarding(),
                    ),
                    const Divider(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.delete_sweep_outlined,
                          color: Vi6Colors.wantedRed),
                      title: Text(
                        l10n.resetLocalData,
                        style: const TextStyle(color: Vi6Colors.wantedRed),
                      ),
                      onTap: () => _confirmWipe(context, store),
                    ),
                    const Divider(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.verified_rounded,
                          color: Vi6Colors.leonidaGreen),
                      title: Text(l10n.appName),
                      subtitle: const Text(
                        'gtvi.guide • No Login Required • AdMob + Yandex Geo-Routing',
                        style: TextStyle(
                            color: Vi6Colors.textSecondary, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _PerkUnlockRow extends StatelessWidget {
  const _PerkUnlockRow({required this.perk});
  final RewardedPerk perk;

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final watched = store.videosWatchedFor(perk);
    final unlocked = store.isPerkUnlocked(perk);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (unlocked ? Vi6Colors.leonidaGreen : Vi6Colors.vicePink)
              .withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          unlocked ? Icons.check_circle_rounded : perkIcon(perk),
          color: unlocked ? Vi6Colors.leonidaGreen : Vi6Colors.vicePink,
          size: 20,
        ),
      ),
      title: Text(
        perkTitle(l10n, perk),
        style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(
        perkDesc(l10n, perk),
        style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 11.5),
      ),
      trailing: unlocked
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: Vi6Colors.leonidaGreen.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: Vi6Colors.leonidaGreen.withValues(alpha: 0.5),
                ),
              ),
              child: const Text(
                'UNLOCKED',
                style: TextStyle(
                  color: Vi6Colors.leonidaGreen,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            )
          : TextButton(
              onPressed: () => showRewardedUnlockSheet(context, perk: perk),
              style: TextButton.styleFrom(
                backgroundColor: Vi6Colors.vicePink.withValues(alpha: 0.16),
                foregroundColor: Vi6Colors.vicePink,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                '$watched/${AdConfig.videosRequiredPerUnlock} ▶',
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
              ),
            ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Vi6Colors.bgElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Vi6Colors.borderSubtle),
        ),
        child: Column(
          children: [
            Text(value, style: Vi6Theme.display(22, color: color)),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 10.5)),
          ],
        ),
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  const _SettingCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Vi6Colors.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Vi6Colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}

class _SettingLabel extends StatelessWidget {
  const _SettingLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Vi6Colors.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _SegmentPill extends StatelessWidget {
  const _SegmentPill({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.2) : Vi6Colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : Vi6Colors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: selected ? color : Vi6Colors.textSecondary,
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
            ),
          ),
        ),
      ),
    );
  }
}
