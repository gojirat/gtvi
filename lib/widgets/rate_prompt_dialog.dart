import 'package:flutter/material.dart';
import '../ads/ad_config.dart';
import '../l10n/generated/app_localizations.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';

/// Displays the VI6 Rate Pop-Up Dialog wired to iOS App Store ID `6840161693`
/// and Google Play package `gtvi.guide`.
Future<void> showVi6RateDialog(BuildContext context) async {
  final store = Vi6Scope.of(context);
  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (ctx) => _RatePromptDialog(store: store),
  );
}

class _RatePromptDialog extends StatefulWidget {
  const _RatePromptDialog({required this.store});
  final Vi6Store store;

  @override
  State<_RatePromptDialog> createState() => _RatePromptDialogState();
}

class _RatePromptDialogState extends State<_RatePromptDialog> {
  int _selectedStars = 5;

  Future<void> _submitRating() async {
    await widget.store.markReviewSubmitted();
    await widget.store.openStoreReviewPage();
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Thank you for supporting VI6! Opening store review (ID 6840161693)…',
        ),
      ),
    );
  }

  Future<void> _snooze() async {
    await widget.store.snoozeReviewPrompt();
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Dialog(
      backgroundColor: Vi6Colors.bgElevated,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Vi6Colors.vicePink.withValues(alpha: 0.55), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/icon.png', width: 64, height: 64),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.rateTitle.toUpperCase(),
              textAlign: TextAlign.center,
              style: Vi6Theme.display(28, letterSpacing: 1.4),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.rateBody,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Vi6Colors.textSecondary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),

            // Interactive 5-Star Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starNum = index + 1;
                final filled = starNum <= _selectedStars;
                return GestureDetector(
                  onTap: () => setState(() => _selectedStars = starNum),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      filled ? Icons.star_rounded : Icons.star_border_rounded,
                      size: 36,
                      color: filled ? Vi6Colors.sunsetGold : Vi6Colors.textMuted,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 6),
            Text(
              'App Store ID: ${AdConfig.iosAppStoreId} • ${AdConfig.bundleId}',
              style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 10.5),
            ),
            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: Vi6Colors.viceGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ElevatedButton.icon(
                  onPressed: _submitRating,
                  icon: const Icon(Icons.star_rounded, color: Colors.black, size: 20),
                  label: Text(
                    l10n.rateNow.toUpperCase(),
                    style: Vi6Theme.display(19, color: Colors.black, letterSpacing: 1.3),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: _snooze,
              child: Text(
                l10n.rateLater,
                style: const TextStyle(color: Vi6Colors.textSecondary, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
