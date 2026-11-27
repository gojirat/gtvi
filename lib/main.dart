import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'l10n/generated/app_localizations.dart';
import 'screens/cheats_screen.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_screen.dart';
import 'state/vi6_store.dart';
import 'theme/vi6_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  final store = Vi6Store();
  await store.init();
  runApp(Vi6App(store: store));
}

class Vi6App extends StatelessWidget {
  const Vi6App({super.key, required this.store});
  final Vi6Store store;

  @override
  Widget build(BuildContext context) {
    return Vi6Scope(
      store: store,
      child: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          return MaterialApp(
            onGenerateTitle: (ctx) => AppLocalizations.of(ctx)!.appName,
            debugShowCheckedModeBanner: false,
            theme: Vi6Theme.darkTheme(),
            locale: store.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const _RootGate(),
          );
        },
      ),
    );
  }
}

class _RootGate extends StatelessWidget {
  const _RootGate();

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    if (!store.onboardingCompleted) {
      return const OnboardingScreen();
    }
    return const Vi6MainShell();
  }
}

class Vi6MainShell extends StatelessWidget {
  const Vi6MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final l10n = AppLocalizations.of(context)!;
    final idx = store.activeTabIndex;

    final tabs = [
      (Icons.home_rounded, l10n.tabHome),
      (Icons.map_rounded, l10n.tabMap),
      (Icons.gamepad_rounded, l10n.tabCheats),
      (Icons.bookmark_rounded, l10n.tabSaved),
      (Icons.person_rounded, l10n.tabProfile),
    ];

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      extendBody: true,
      body: IndexedStack(
        index: idx,
        children: const [
          HomeScreen(),
          MapScreen(),
          CheatsScreen(),
          SavedScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 66,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Vi6Colors.bgElevated.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Vi6Colors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: List.generate(tabs.length, (i) {
                  final active = i == idx;
                  final tab = tabs[i];
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => store.setActiveTab(i),
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 3,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? Vi6Colors.vicePink.withValues(alpha: 0.18)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              tab.$1,
                              size: 22,
                              color: active
                                  ? Vi6Colors.vicePink
                                  : Vi6Colors.textMuted,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tab.$2,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: active
                                    ? Vi6Colors.vicePink
                                    : Vi6Colors.textMuted,
                                fontSize: 10.5,
                                fontWeight:
                                    active ? FontWeight.w800 : FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
