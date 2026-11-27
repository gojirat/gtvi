import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/catalog_models.dart';
import '../theme/vi6_theme.dart';

class Vi6Wordmark extends StatelessWidget {
  const Vi6Wordmark({super.key, this.height = 28});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/wordmark.png',
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => Text(
        'VI6',
        style: Vi6Theme.display(height, color: Vi6Colors.vicePink),
      ),
    );
  }
}

class Vi6PinBadge extends StatelessWidget {
  const Vi6PinBadge({
    super.key,
    required this.pinAsset,
    this.size = 36,
    this.accentColor = Vi6Colors.vicePink,
    this.selected = false,
  });

  final String pinAsset;
  final double size;
  final Color accentColor;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.16),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? accentColor.withValues(alpha: 0.28) : Vi6Colors.surfaceHigh,
        border: Border.all(
          color: selected ? accentColor : accentColor.withValues(alpha: 0.55),
          width: selected ? 2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: (selected ? accentColor : Colors.black).withValues(alpha: 0.45),
            blurRadius: selected ? 12 : 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(
        pinAsset,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => Icon(
          Icons.place_rounded,
          size: size * 0.55,
          color: accentColor,
        ),
      ),
    );
  }
}

class Vi6SectionHeader extends StatelessWidget {
  const Vi6SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: Vi6Theme.display(22, letterSpacing: 1.4),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(
                    color: Vi6Colors.textSecondary,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class Vi6ButtonChip extends StatelessWidget {
  const Vi6ButtonChip({
    super.key,
    required this.token,
    required this.platform,
    this.compact = false,
  });

  final String token;
  final CheatPlatform platform;
  final bool compact;

  Color _accentFor(String t) {
    switch (t) {
      case '▲':
        return const Color(0xFF40E0C8);
      case '◯':
        return const Color(0xFFFF6B6B);
      case '✕':
        return const Color(0xFF7CA7FF);
      case '■':
        return const Color(0xFFE58CE2);
      case 'Y':
        return const Color(0xFFF8D676);
      case 'B':
        return const Color(0xFFEF5350);
      case 'A':
        return const Color(0xFF66BB6A);
      case 'X':
        return const Color(0xFF42A5F5);
      case 'L1':
      case 'L2':
      case 'R1':
      case 'R2':
      case 'LB':
      case 'LT':
      case 'RB':
      case 'RT':
        return Vi6Colors.viceLavender;
      default:
        return Vi6Colors.textPrimary;
    }
  }

  IconData? _iconFor(String t) {
    return switch (t) {
      '▲' => Icons.change_history_rounded,
      '◯' => Icons.radio_button_unchecked_rounded,
      '✕' => Icons.close_rounded,
      '■' => Icons.crop_square_rounded,
      'LEFT' => Icons.arrow_back_rounded,
      'RIGHT' => Icons.arrow_forward_rounded,
      'UP' => Icons.arrow_upward_rounded,
      'DOWN' => Icons.arrow_downward_rounded,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(token);
    final iconData = _iconFor(token);
    final isRound = const {
      '▲', '◯', '✕', '■', 'A', 'B', 'X', 'Y', 'LEFT', 'RIGHT', 'UP', 'DOWN',
    }.contains(token);
    return Container(
      constraints: BoxConstraints(
        minWidth: compact ? 26 : 32,
        minHeight: compact ? 26 : 32,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isRound ? (compact ? 6 : 8) : (compact ? 7 : 9),
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(isRound ? 99 : 8),
        border: Border.all(color: accent.withValues(alpha: 0.6), width: 1.1),
      ),
      child: Center(
        widthFactor: 1,
        child: iconData != null
            ? Icon(iconData, size: compact ? 13 : 15.5, color: accent)
            : Text(
                token,
                style: TextStyle(
                  color: accent,
                  fontSize: compact ? 11 : 12.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
      ),
    );
  }
}

class Vi6ButtonSequence extends StatelessWidget {
  const Vi6ButtonSequence({
    super.key,
    required this.tokens,
    required this.platform,
    this.compact = false,
  });

  final List<String> tokens;
  final CheatPlatform platform;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: compact ? 5 : 6,
      runSpacing: compact ? 5 : 6,
      children: [
        for (final t in tokens)
          Vi6ButtonChip(token: t, platform: platform, compact: compact),
      ],
    );
  }
}

class Vi6StatBar extends StatelessWidget {
  const Vi6StatBar({
    super.key,
    required this.label,
    required this.value,
    this.accent = Vi6Colors.oceanCyan,
  });

  final String label;
  final int value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final frac = (value.clamp(0, 100)) / 100.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Vi6Colors.textSecondary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                '$value',
                style: TextStyle(
                  color: accent,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: Container(
              height: 7,
              color: Vi6Colors.surfaceHigh,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: frac,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      gradient: LinearGradient(
                        colors: [accent.withValues(alpha: 0.75), accent],
                      ),
                    ),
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

class Vi6ConfidencePill extends StatelessWidget {
  const Vi6ConfidencePill({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = switch (label.toLowerCase()) {
      'confirmed' => Vi6Colors.leonidaGreen,
      'observed' => Vi6Colors.oceanCyan,
      'classic' => Vi6Colors.sunsetGold,
      _ => Vi6Colors.viceLavender,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class Vi6EditionBadge extends StatelessWidget {
  const Vi6EditionBadge({
    super.key,
    required this.ownedUltimate,
  });

  final bool ownedUltimate;

  @override
  Widget build(BuildContext context) {
    final color = ownedUltimate ? Vi6Colors.sunsetGold : Vi6Colors.vicePink;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.workspace_premium_rounded, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            ownedUltimate ? 'Ultimate • Owned' : 'Ultimate Exclusive',
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class Vi6CatalogCard extends StatelessWidget {
  const Vi6CatalogCard({
    super.key,
    required this.item,
    required this.isSaved,
    required this.isCollected,
    required this.isSpoilerGated,
    required this.onTap,
    required this.onToggleSave,
  });

  final CatalogItem item;
  final bool isSaved;
  final bool isCollected;
  final bool isSpoilerGated;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final region = Vi6SeedData.regionById(item.regionId);
    final accent = item.category.accent;

    return Material(
      color: Vi6Colors.surfaceCard,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isCollected
                  ? accent.withValues(alpha: 0.5)
                  : Vi6Colors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Media / Pin Header
              Expanded(
                flex: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (item.imageAsset != null)
                      Image.asset(
                        item.imageAsset!,
                        fit: BoxFit.cover,
                      )
                    else
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              accent.withValues(alpha: 0.22),
                              Vi6Colors.bgElevated,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Vi6PinBadge(
                            pinAsset: item.pinAsset,
                            size: 56,
                            accentColor: accent,
                          ),
                        ),
                      ),
                    // Subtle bottom scrim
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.72),
                            ],
                            stops: const [0.45, 1.0],
                          ),
                        ),
                      ),
                    ),
                    // Top-left category / spoiler pill
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: accent.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          isSpoilerGated
                              ? 'Ch.${item.spoilerChapter} Spoiler'
                              : item.category.singular,
                          style: TextStyle(
                            color: isSpoilerGated
                                ? Vi6Colors.sunsetGold
                                : accent,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    // Save bookmark button
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: onToggleSave,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withValues(alpha: 0.68),
                            border: Border.all(
                              color: isSaved
                                  ? Vi6Colors.vicePink
                                  : Vi6Colors.border,
                            ),
                          ),
                          child: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 16,
                            color: isSaved
                                ? Vi6Colors.vicePink
                                : Vi6Colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    // Collected badge
                    if (isCollected)
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Vi6Colors.leonidaGreen,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.check_rounded,
                                size: 12,
                                color: Colors.black,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                item.category.collectedLabel,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Card Copy
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Vi6Colors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Vi6Colors.textSecondary,
                          fontSize: 11.5,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12,
                            color: accent,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              region.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Vi6Colors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          if (item.price != null)
                            Text(
                              item.price!,
                              style: const TextStyle(
                                color: Vi6Colors.sunsetGold,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                        ],
                      ),
                    ],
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
