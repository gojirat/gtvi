import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/rewarded_unlock_sheet.dart';
import '../widgets/vi6_widgets.dart';
import 'detail_screen.dart';
import 'submit_spawn_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key, this.initialFocus});

  final MapFocusRequest? initialFocus;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const double _canvasW = 1454;
  static const double _canvasH = 3232;

  final TransformationController _transformCtrl = TransformationController();
  final Set<CatalogCategory> _hiddenCategories = {};
  bool _showLabels = true;
  bool _showPersonalPins = true;
  bool _hideVerified = false;
  bool _pinDropMode = false;
  String _searchQuery = '';
  String? _selectedSpawnId;
  String? _selectedPinId;
  bool _initializedCamera = false;

  @override
  void dispose() {
    _transformCtrl.dispose();
    super.dispose();
  }

  void _centerOn(double normX, double normY, {double scale = 1.65}) {
    final size = MediaQuery.of(context).size;
    final mapX = normX * _canvasW;
    final mapY = normY * _canvasH;
    final tx = (size.width / 2) - mapX * scale;
    final ty = (size.height / 2) - mapY * scale;
    _transformCtrl.value = Matrix4.identity()
      ..translateByDouble(tx, ty, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final store = Vi6Scope.of(context);
    final req = widget.initialFocus ?? store.consumeMapFocus();
    if (req != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _selectedSpawnId = req.spawnId;
          _selectedPinId = req.pinId;
        });
        _centerOn(req.x, req.y, scale: req.spawnId != null || req.pinId != null ? 2.1 : 1.5);
        if (req.spawnId != null) {
          final sp = store.allSpawns.where((s) => s.id == req.spawnId).firstOrNull;
          if (sp != null) _showSpawnSheet(sp);
        } else if (req.pinId != null) {
          final pin = store.personalPins.where((p) => p.id == req.pinId).firstOrNull;
          if (pin != null) _showPinSheet(pin);
        }
      });
    } else if (!_initializedCamera) {
      _initializedCamera = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        // Center on Leonida landmass (Vice City / Central Leonida)
        _centerOn(0.56, 0.36, scale: 0.72);
      });
    }
  }

  void _handleCanvasTapOrLongPress(Offset localPosition) {
    final normX = (localPosition.dx / _canvasW).clamp(0.05, 0.95);
    final normY = (localPosition.dy / _canvasH).clamp(0.04, 0.92);
    _openPinForm(x: normX, y: normY);
    if (_pinDropMode) {
      setState(() => _pinDropMode = false);
    }
  }

  Future<void> _openPinForm({
    required double x,
    required double y,
    PersonalPin? existing,
  }) async {
    final store = Vi6Scope.of(context);
    if (existing == null && !store.canAddMorePins) {
      final unlocked = await showRewardedUnlockSheet(
        context,
        perk: RewardedPerk.unlimitedPins,
      );
      if (!unlocked || !mounted) return;
    }
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final noteCtrl = TextEditingController(text: existing?.note ?? '');
    int selectedColor = existing?.colorValue ?? Vi6Colors.vicePink.toARGB32();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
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
                  const SizedBox(height: 14),
                  Text(
                    existing == null ? 'DROP PERSONAL PIN' : 'EDIT PIN',
                    style: Vi6Theme.display(24, letterSpacing: 1.4),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Unlimited pins • Saved locally at (${(x * 100).toStringAsFixed(1)}, ${(y * 100).toStringAsFixed(1)})',
                    style: const TextStyle(color: Vi6Colors.textMuted, fontSize: 12),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: titleCtrl,
                    autofocus: existing == null,
                    decoration: const InputDecoration(
                      labelText: 'Pin label',
                      hintText: 'e.g. Stashed Airboat, Rare Supercar Spot…',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: noteCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Notes (optional)',
                      hintText: 'Time of day, loot details, or escape route…',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Pin colour',
                    style: TextStyle(color: Vi6Colors.textSecondary, fontSize: 12.5),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    children: [
                      for (final c in Vi6Colors.pinSwatches)
                        GestureDetector(
                          onTap: () => setModalState(
                            () => selectedColor = c.toARGB32(),
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selectedColor == c.toARGB32()
                                    ? Colors.white
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                            ),
                            child: selectedColor == c.toARGB32()
                                ? const Icon(Icons.check, size: 16, color: Colors.black)
                                : null,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (existing == null) {
                          final pin = await store.addPersonalPin(
                            title: titleCtrl.text,
                            note: noteCtrl.text,
                            colorValue: selectedColor,
                            x: x,
                            y: y,
                          );
                          if (pin != null && mounted) {
                            setState(() => _selectedPinId = pin.id);
                          }
                        } else {
                          await store.updatePersonalPin(
                            existing.copyWith(
                              title: titleCtrl.text.trim().isEmpty
                                  ? existing.title
                                  : titleCtrl.text.trim(),
                              note: noteCtrl.text.trim(),
                              colorValue: selectedColor,
                            ),
                          );
                        }
                        if (ctx.mounted) Navigator.of(ctx).pop();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(existing == null ? 'Pinned!' : 'Pin updated'),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(selectedColor),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        existing == null ? 'SAVE PIN' : 'UPDATE PIN',
                        style: Vi6Theme.display(18, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showSpawnSheet(SpawnPoint spawn) {
    final store = Vi6Scope.of(context);
    final region = Vi6SeedData.regionById(spawn.regionId);
    final linkedItem =
        spawn.itemId != null ? Vi6SeedData.itemById(spawn.itemId!) : null;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) {
        return AnimatedBuilder(
          animation: store,
          builder: (ctx, _) {
            final saved = store.isSpawnSaved(spawn.id);
            final verified = store.isSpawnVerified(spawn.id);

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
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
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Vi6PinBadge(
                        pinAsset: spawn.pinAsset,
                        size: 46,
                        accentColor: spawn.category.accent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              spawn.title,
                              style: const TextStyle(
                                color: Vi6Colors.textPrimary,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${spawn.category.title} • ${region.name}${spawn.timeOfDay != null ? ' • ${spawn.timeOfDay}' : ''}',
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
                  const SizedBox(height: 12),
                  Text(
                    spawn.description,
                    style: const TextStyle(
                      color: Vi6Colors.textSecondary,
                      fontSize: 14,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final res = await store.toggleSpawnSaved(spawn.id);
                            if (res == null && ctx.mounted) {
                              await showRewardedUnlockSheet(
                                ctx,
                                perk: RewardedPerk.unlimitedSaves,
                              );
                            }
                          },
                          icon: Icon(
                            saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: saved ? Vi6Colors.vicePink : Vi6Colors.textPrimary,
                          ),
                          label: Text(saved ? 'Saved' : 'Save Spot'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Vi6Colors.textPrimary,
                            side: BorderSide(
                              color: saved ? Vi6Colors.vicePink : Vi6Colors.border,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => store.toggleSpawnVerified(spawn.id),
                          icon: Icon(
                            verified
                                ? Icons.check_circle_rounded
                                : Icons.check_circle_outline_rounded,
                            color: verified
                                ? Vi6Colors.leonidaGreen
                                : Vi6Colors.textPrimary,
                          ),
                          label: Text(verified ? 'Found' : 'Mark Found'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Vi6Colors.textPrimary,
                            side: BorderSide(
                              color: verified
                                  ? Vi6Colors.leonidaGreen
                                  : Vi6Colors.border,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (linkedItem != null) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(item: linkedItem),
                            ),
                          );
                        },
                        icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        label: const Text('OPEN FULL DETAILS'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: spawn.category.accent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showPinSheet(PersonalPin pin) {
    final store = Vi6Scope.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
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
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: pin.color.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: pin.color, width: 1.5),
                    ),
                    child: Icon(Icons.push_pin_rounded, color: pin.color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pin.title,
                          style: const TextStyle(
                            color: Vi6Colors.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text(
                          'My Pin • Personal Map Marker',
                          style: TextStyle(color: Vi6Colors.textSecondary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (pin.note.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  pin.note,
                  style: const TextStyle(
                    color: Vi6Colors.textSecondary,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _openPinForm(x: pin.x, y: pin.y, existing: pin);
                      },
                      icon: const Icon(Icons.edit_rounded, size: 18),
                      label: const Text('Edit Pin'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Vi6Colors.textPrimary,
                        side: const BorderSide(color: Vi6Colors.border),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await store.deletePersonalPin(pin.id);
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      icon: const Icon(Icons.delete_outline_rounded,
                          size: 18, color: Vi6Colors.wantedRed),
                      label: const Text('Delete',
                          style: TextStyle(color: Vi6Colors.wantedRed)),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Vi6Colors.wantedRed.withValues(alpha: 0.5),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _openFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Vi6Colors.bgElevated,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            void toggle(CatalogCategory c) {
              setModalState(() {
                if (_hiddenCategories.contains(c)) {
                  _hiddenCategories.remove(c);
                } else {
                  _hiddenCategories.add(c);
                }
              });
              setState(() {});
            }

            return DraggableScrollableSheet(
              initialChildSize: 0.72,
              maxChildSize: 0.9,
              minChildSize: 0.45,
              expand: false,
              builder: (_, scrollCtrl) {
                return ListView(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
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
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Text(AppLocalizations.of(ctx)!.mapFilters,
                            style: Vi6Theme.display(26)),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            setModalState(() => _hiddenCategories.clear());
                            setState(() {});
                          },
                          child: Text(AppLocalizations.of(ctx)!.showAll,
                              style: const TextStyle(color: Vi6Colors.oceanCyan)),
                        ),
                        TextButton(
                          onPressed: () {
                            setModalState(() =>
                                _hiddenCategories.addAll(CatalogCategory.values));
                            setState(() {});
                          },
                          child: Text(AppLocalizations.of(ctx)!.hideAll,
                              style: const TextStyle(color: Vi6Colors.textSecondary)),
                        ),
                      ],
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Region & district labels'),
                      value: _showLabels,
                      activeThumbColor: Vi6Colors.vicePink,
                      onChanged: (v) {
                        setModalState(() => _showLabels = v);
                        setState(() {});
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(AppLocalizations.of(ctx)!.myPins),
                      value: _showPersonalPins,
                      activeThumbColor: Vi6Colors.vicePink,
                      onChanged: (v) {
                        setModalState(() => _showPersonalPins = v);
                        setState(() {});
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Hide Found / Verified spawns'),
                      subtitle: Vi6Scope.of(ctx).isPerkUnlocked(RewardedPerk.proMapTools)
                          ? null
                          : const Text(
                              'Unlock free with 3 short videos',
                              style: TextStyle(color: Vi6Colors.sunsetGold, fontSize: 11.5),
                            ),
                      value: _hideVerified,
                      activeThumbColor: Vi6Colors.leonidaGreen,
                      onChanged: (v) async {
                        if (v && !Vi6Scope.of(ctx).isPerkUnlocked(RewardedPerk.proMapTools)) {
                          final unlocked = await showRewardedUnlockSheet(
                            ctx,
                            perk: RewardedPerk.proMapTools,
                          );
                          if (!unlocked) return;
                        }
                        setModalState(() => _hideVerified = v);
                        setState(() {});
                      },
                    ),
                    const Divider(height: 24),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in CatalogCategory.values)
                          FilterChip(
                            selected: !_hiddenCategories.contains(c),
                            onSelected: (_) => toggle(c),
                            avatar: Image.asset(c.pinAsset, width: 18, height: 18),
                            label: Text(c.title),
                            selectedColor: c.accent.withValues(alpha: 0.24),
                            checkmarkColor: c.accent,
                          ),
                      ],
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final q = _searchQuery.trim().toLowerCase();

    final visibleSpawns = store.allSpawns.where((s) {
      if (_hiddenCategories.contains(s.category)) return false;
      if (_hideVerified && store.isSpawnVerified(s.id)) return false;
      if (q.isNotEmpty) {
        final reg = Vi6SeedData.regionById(s.regionId).name.toLowerCase();
        return s.title.toLowerCase().contains(q) ||
            s.description.toLowerCase().contains(q) ||
            reg.contains(q) ||
            s.category.title.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    final visiblePins = _showPersonalPins
        ? store.personalPins.where((p) {
            if (q.isEmpty) return true;
            return p.title.toLowerCase().contains(q) ||
                p.note.toLowerCase().contains(q);
          }).toList()
        : const <PersonalPin>[];

    final activeFilterCount =
        _hiddenCategories.length + (_hideVerified ? 1 : 0);

    return Scaffold(
      backgroundColor: const Color(0xFF2889B1),
      body: Stack(
        children: [
          // Zoomable / Pannable Leonida Map Canvas
          InteractiveViewer(
            transformationController: _transformCtrl,
            constrained: false,
            boundaryMargin: const EdgeInsets.all(240),
            minScale: 0.32,
            maxScale: 4.5,
            child: GestureDetector(
              onLongPressStart: (d) => _handleCanvasTapOrLongPress(d.localPosition),
              onTapUp: _pinDropMode
                  ? (d) => _handleCanvasTapOrLongPress(d.localPosition)
                  : null,
              child: SizedBox(
                width: _canvasW,
                height: _canvasH,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/map_state.jpg',
                        fit: BoxFit.fill,
                      ),
                    ),

                    // Region & District Labels
                    if (_showLabels)
                      for (final r in Vi6SeedData.regions)
                        Positioned(
                          left: r.x * _canvasW - 90,
                          top: r.y * _canvasH - 16,
                          width: 180,
                          child: IgnorePointer(
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(
                                    alpha: r.type == 'region' ? 0.56 : 0.40,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  r.name.toUpperCase(),
                                  textAlign: TextAlign.center,
                                  style: Vi6Theme.display(
                                    r.type == 'region' ? 24 : 15,
                                    color: r.type == 'region'
                                        ? Colors.white
                                        : Vi6Colors.blushCoral,
                                    letterSpacing: r.type == 'region' ? 2.2 : 1.4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                    // Spawn Markers
                    for (final s in visibleSpawns)
                      Positioned(
                        left: s.x * _canvasW - 22,
                        top: s.y * _canvasH - 22,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedSpawnId = s.id;
                              _selectedPinId = null;
                            });
                            _showSpawnSheet(s);
                          },
                          child: Opacity(
                            opacity: store.isSpawnVerified(s.id) ? 0.55 : 1.0,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Vi6PinBadge(
                                  pinAsset: s.pinAsset,
                                  size: _selectedSpawnId == s.id ? 50 : 42,
                                  accentColor: s.category.accent,
                                  selected: _selectedSpawnId == s.id,
                                ),
                                if (store.isSpawnVerified(s.id))
                                  Positioned(
                                    right: -2,
                                    bottom: -2,
                                    child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: const BoxDecoration(
                                        color: Vi6Colors.leonidaGreen,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        size: 11,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // Personal Dropped Pins
                    for (final pin in visiblePins)
                      Positioned(
                        left: pin.x * _canvasW - 20,
                        top: pin.y * _canvasH - 36,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPinId = pin.id;
                              _selectedSpawnId = null;
                            });
                            _showPinSheet(pin);
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.85),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: pin.color,
                                    width: _selectedPinId == pin.id ? 2 : 1.2,
                                  ),
                                ),
                                child: Text(
                                  pin.title,
                                  style: TextStyle(
                                    color: pin.color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.location_pin,
                                color: pin.color,
                                size: 34,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Top Floating Search + Filter Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: Vi6Colors.bgElevated.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Vi6Colors.border),
                          ),
                          child: TextField(
                            onChanged: (v) => setState(() => _searchQuery = v),
                            style: const TextStyle(fontSize: 13.5),
                            decoration: InputDecoration(
                              hintText: 'Search Leonida pins & spawns…',
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                size: 20,
                                color: Vi6Colors.textSecondary,
                              ),
                              suffixIcon: _searchQuery.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.close, size: 18),
                                      onPressed: () =>
                                          setState(() => _searchQuery = ''),
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _MapChromeBtn(
                        icon: Icons.tune_rounded,
                        badge: activeFilterCount > 0 ? '$activeFilterCount' : null,
                        onTap: _openFilterSheet,
                      ),
                      const SizedBox(width: 8),
                      _MapChromeBtn(
                        icon: _pinDropMode
                            ? Icons.close_rounded
                            : Icons.add_location_alt_rounded,
                        active: _pinDropMode,
                        onTap: () =>
                            setState(() => _pinDropMode = !_pinDropMode),
                      ),
                    ],
                  ),
                  if (_pinDropMode)
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Vi6Colors.vicePink,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.touch_app_rounded,
                              size: 16, color: Colors.black),
                          SizedBox(width: 8),
                          Text(
                            'Tap anywhere on Leonida to drop a personal pin',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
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

          // Right-Side Floating Quick Actions (Zoom Reset, Submit Spawn, Count Pill)
          Positioned(
            right: 14,
            bottom: 108,
            child: Column(
              children: [
                _MapChromeBtn(
                  icon: Icons.my_location_rounded,
                  tooltip: 'Reset View',
                  onTap: () => _centerOn(0.56, 0.36, scale: 0.72),
                ),
                const SizedBox(height: 8),
                _MapChromeBtn(
                  icon: Icons.add_circle_outline_rounded,
                  tooltip: AppLocalizations.of(context)!.submitSpawn,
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
              ],
            ),
          ),

          // Bottom-Left Hint Pill
          Positioned(
            left: 14,
            bottom: 108,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Vi6Colors.bgElevated.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: Vi6Colors.border),
              ),
              child: Text(
                '${visibleSpawns.length} spawns • ${visiblePins.length} pins • Long-press to pin',
                style: const TextStyle(
                  color: Vi6Colors.textSecondary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapChromeBtn extends StatelessWidget {
  const _MapChromeBtn({
    required this.icon,
    required this.onTap,
    this.badge,
    this.active = false,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? badge;
  final bool active;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final btn = GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: active
                  ? Vi6Colors.vicePink
                  : Vi6Colors.bgElevated.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: active ? Vi6Colors.vicePink : Vi6Colors.border,
              ),
            ),
            child: Icon(
              icon,
              color: active ? Colors.black : Vi6Colors.textPrimary,
              size: 21,
            ),
          ),
          if (badge != null)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: const BoxDecoration(
                  color: Vi6Colors.vicePink,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  badge!,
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
    );
    return tooltip != null ? Tooltip(message: tooltip!, child: btn) : btn;
  }
}
