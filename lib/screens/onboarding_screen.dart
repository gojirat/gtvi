import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  static const int _totalPages = 4;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _totalPages - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    } else {
      Vi6Scope.of(context).completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Chrome: Progress segments + Skip
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: List.generate(_totalPages, (idx) {
                        final active = idx <= _page;
                        return Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 240),
                            height: 4,
                            margin: EdgeInsets.only(right: idx == _totalPages - 1 ? 0 : 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color: active ? Vi6Colors.vicePink : Vi6Colors.border,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: () => store.completeOnboarding(),
                    child: Text(
                      l10n.skipIntro,
                      style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  _WelcomePage(l10n: l10n),
                  _MapTourPage(l10n: l10n),
                  _CollectTourPage(l10n: l10n),
                  _SetupPage(store: store, l10n: l10n),
                ],
              ),
            ),
            // Footer CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: Vi6Colors.viceGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      _page == _totalPages - 1
                          ? l10n.startExploring
                          : l10n.continueLabel,
                      style: Vi6Theme.display(20, color: Colors.black, letterSpacing: 1.6),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Image.asset('assets/images/wordmark_large.png', height: 84),
          const SizedBox(height: 18),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/images/item_hero.jpg', fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.85),
                        ],
                        stops: const [0.45, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Row(
                      children: [
                        _MiniThumb('assets/images/item_1.jpg'),
                        const SizedBox(width: 8),
                        _MiniThumb('assets/images/item_2.jpg'),
                        const SizedBox(width: 8),
                        _MiniThumb('assets/images/item_3.jpg'),
                        const SizedBox(width: 8),
                        _MiniThumb('assets/images/item_4.jpg'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.onboardingHeroTitle,
            textAlign: TextAlign.center,
            style: Vi6Theme.display(34, letterSpacing: 1.6),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingHeroBody,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 14.5,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _MiniThumb extends StatelessWidget {
  const _MiniThumb(this.asset);
  final String asset;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1.25,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white24),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(asset, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}

class _MapTourPage extends StatelessWidget {
  const _MapTourPage({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/map_city.jpg',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0.1, -0.15),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.12),
                          Colors.black.withValues(alpha: 0.72),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: const [
                        _FloatingPinPreview('assets/pins/vehiclerandy.png', 'Randy’s List'),
                        _FloatingPinPreview('assets/pins/ammunation.png', 'Ammu-Nation'),
                        _FloatingPinPreview('assets/pins/safehouse.png', 'Safehouse'),
                        _FloatingPinPreview('assets/pins/stuntjump.png', 'Stunt Jump'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.onboardingMapTitle,
            textAlign: TextAlign.center,
            style: Vi6Theme.display(32, letterSpacing: 1.5),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingMapBody,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 14.5,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _FloatingPinPreview extends StatelessWidget {
  const _FloatingPinPreview(this.asset, this.label);
  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Vi6Colors.vicePink.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(asset, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Vi6Colors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CollectTourPage extends StatelessWidget {
  const _CollectTourPage({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                _FeatureTile(
                  icon: Icons.gamepad_rounded,
                  color: Vi6Colors.vicePink,
                  title: 'Console Cheats',
                  body: 'Every cheat shows buttons for PS5 or Xbox Series X|S with one-tap copy.',
                ),
                _FeatureTile(
                  icon: Icons.bookmark_added_rounded,
                  color: Vi6Colors.oceanCyan,
                  title: 'Free Video Unlocks',
                  body: 'Zero IAP — watch 3 optional short videos to unlock any bonus perk permanently.',
                ),
                _FeatureTile(
                  icon: Icons.visibility_off_rounded,
                  color: Vi6Colors.sunsetGold,
                  title: 'Spoiler Shield',
                  body: 'Set your story chapter so missions past your progress stay hidden.',
                ),
                _FeatureTile(
                  icon: Icons.style_rounded,
                  color: Vi6Colors.viceMint,
                  title: 'Share Cards',
                  body: 'Generate Vice-styled collectible cards for any vehicle, gun, or cheat.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.onboardingCollectTitle,
            textAlign: TextAlign.center,
            style: Vi6Theme.display(32, letterSpacing: 1.5),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingCollectBody,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Vi6Colors.textSecondary,
              fontSize: 14.5,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Vi6Colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Vi6Colors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              body,
              style: const TextStyle(
                color: Vi6Colors.textSecondary,
                fontSize: 12,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SetupPage extends StatelessWidget {
  const _SetupPage({required this.store, required this.l10n});
  final Vi6Store store;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.pickYourConsole, style: Vi6Theme.display(30, letterSpacing: 1.4)),
          const SizedBox(height: 4),
          const Text(
            'Every cheat shows the buttons for your controller. You can change it later in Cheats or Profile.',
            style: TextStyle(color: Vi6Colors.textSecondary, fontSize: 13.5),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final plat in CheatPlatform.values)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: plat == CheatPlatform.ps5 ? 10 : 0),
                    child: _ChoiceCard(
                      selected: store.platform == plat,
                      title: plat.fullLabel,
                      subtitle: plat == CheatPlatform.ps5 ? '▲ ◯ ✕ ■ • L1/R1' : 'Y B A X • LB/RB',
                      accent: plat == CheatPlatform.ps5
                          ? Vi6Colors.oceanCyan
                          : Vi6Colors.leonidaGreen,
                      onTap: () => store.setPlatform(plat),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(l10n.yourEdition, style: Vi6Theme.display(26, letterSpacing: 1.4)),
          const SizedBox(height: 4),
          const Text(
            'Highlights edition-exclusive vehicles and bonus packs across the catalog.',
            style: TextStyle(color: Vi6Colors.textSecondary, fontSize: 13.5),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final ed in GameEdition.values)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: ed == GameEdition.standard ? 10 : 0),
                    child: _ChoiceCard(
                      selected: store.edition == ed,
                      title: ed.fullLabel,
                      subtitle: ed == GameEdition.standard
                          ? 'Base Leonida copy'
                          : 'Includes bonus rides',
                      accent: Vi6Colors.sunsetGold,
                      onTap: () => store.setEdition(ed),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text('PROTAGONIST FOCUS', style: Vi6Theme.display(26, letterSpacing: 1.4)),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final pref in ProtagonistPref.values)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: pref != ProtagonistPref.lucia ? 8 : 0,
                    ),
                    child: _ChoiceCard(
                      selected: store.protagonist == pref,
                      title: pref.shortLabel,
                      subtitle: pref == ProtagonistPref.both ? 'Duo' : 'Lead',
                      accent: Vi6Colors.vicePink,
                      onTap: () => store.setProtagonist(pref),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? accent.withValues(alpha: 0.16) : Vi6Colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? accent : Vi6Colors.border,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? accent : Vi6Colors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                if (selected) Icon(Icons.check_circle_rounded, color: accent, size: 17),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}
