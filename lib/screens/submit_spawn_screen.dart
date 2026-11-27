import 'package:flutter/material.dart';
import '../data/seed_data.dart';
import '../models/catalog_models.dart';
import '../state/vi6_store.dart';
import '../theme/vi6_theme.dart';
import '../widgets/vi6_widgets.dart';

class SubmitSpawnScreen extends StatefulWidget {
  const SubmitSpawnScreen({super.key});

  @override
  State<SubmitSpawnScreen> createState() => _SubmitSpawnScreenState();
}

class _SubmitSpawnScreenState extends State<SubmitSpawnScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  CatalogCategory _category = CatalogCategory.vehicles;
  String _regionId = 'vice-city';
  double _normX = 0.72;
  double _normY = 0.37;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_titleCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a name for this spawn spot')),
      );
      return;
    }
    final store = Vi6Scope.of(context);
    final spawn = await store.submitSpawn(
      title: _titleCtrl.text,
      category: _category,
      regionId: _regionId,
      x: _normX,
      y: _normY,
      description: _descCtrl.text.trim().isEmpty
          ? 'Custom spawn added via VI6 map picker.'
          : _descCtrl.text,
      timeOfDay: _timeCtrl.text,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "${spawn.title}" to your Leonida map!')),
    );
    Navigator.of(context).pop();
    store.focusOnMap(
      MapFocusRequest(x: spawn.x, y: spawn.y, spawnId: spawn.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      appBar: AppBar(
        title: Text('SUBMIT SPAWN LOCATION',
            style: Vi6Theme.display(24, letterSpacing: 1.4)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
        children: [
          const Text(
            'Tap anywhere on Leonida to place the crosshair',
            style: TextStyle(color: Vi6Colors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 10),
          // Mini Interactive Crosshair Picker
          LayoutBuilder(
            builder: (context, constraints) {
              const boxH = 260.0;
              final boxW = constraints.maxWidth;
              return GestureDetector(
                onTapDown: (d) {
                  setState(() {
                    _normX = (d.localPosition.dx / boxW).clamp(0.08, 0.92);
                    _normY = (d.localPosition.dy / boxH * 0.65).clamp(0.08, 0.62);
                  });
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: boxH,
                    width: boxW,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/map_state.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.45),
                        ),
                        Positioned(
                          left: _normX * boxW - 18,
                          top: (_normY / 0.65) * boxH - 18,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Vi6Colors.vicePink.withValues(alpha: 0.25),
                              border: Border.all(
                                color: Vi6Colors.vicePink,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.my_location_rounded,
                              size: 18,
                              color: Vi6Colors.vicePink,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Spawn Title',
              hintText: 'e.g. Hidden Superbike behind Ocean Hotel',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<CatalogCategory>(
            initialValue: _category,
            dropdownColor: Vi6Colors.surfaceHigh,
            decoration: const InputDecoration(labelText: 'Category'),
            items: [
              for (final c in CatalogCategory.values)
                DropdownMenuItem(value: c, child: Text(c.title)),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _category = v);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _regionId,
            dropdownColor: Vi6Colors.surfaceHigh,
            decoration: const InputDecoration(labelText: 'Region / District'),
            items: [
              for (final r in Vi6SeedData.regions)
                DropdownMenuItem(value: r.id, child: Text(r.name)),
            ],
            onChanged: (v) {
              if (v != null) {
                final reg = Vi6SeedData.regionById(v);
                setState(() {
                  _regionId = v;
                  _normX = reg.x;
                  _normY = reg.y;
                });
              }
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _timeCtrl,
            decoration: const InputDecoration(
              labelText: 'Best Time of Day (optional)',
              hintText: 'e.g. Dusk / Night / Anytime',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Location Notes',
              hintText: 'Exact landmark, rooftop, or trigger condition…',
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: Vi6Colors.viceGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'ADD TO LEONIDA MAP',
                  style: Vi6Theme.display(20, color: Colors.black, letterSpacing: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MySubmissionsScreen extends StatelessWidget {
  const MySubmissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = Vi6Scope.of(context);
    final subs = store.submittedSpawns;

    return Scaffold(
      backgroundColor: Vi6Colors.bg,
      appBar: AppBar(
        title: Text('MY SUBMISSIONS',
            style: Vi6Theme.display(25, letterSpacing: 1.4)),
        actions: [
          IconButton(
            tooltip: 'Submit Spawn',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SubmitSpawnScreen()),
            ),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: subs.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Spawn locations you submit will appear here and immediately show up on your Leonida map.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Vi6Colors.textSecondary, height: 1.45),
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: subs.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final s = subs[idx];
                return Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Vi6Colors.surfaceCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Vi6Colors.border),
                  ),
                  child: Row(
                    children: [
                      Vi6PinBadge(
                        pinAsset: s.pinAsset,
                        size: 40,
                        accentColor: s.category.accent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                              ),
                            ),
                            Text(
                              '${s.category.title} • ${Vi6SeedData.regionById(s.regionId).name} • ${s.status}',
                              style: const TextStyle(
                                color: Vi6Colors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).popUntil((r) => r.isFirst);
                          store.focusOnMap(
                            MapFocusRequest(x: s.x, y: s.y, spawnId: s.id),
                          );
                        },
                        icon: const Icon(Icons.map_outlined,
                            color: Vi6Colors.oceanCyan),
                      ),
                      IconButton(
                        onPressed: () => store.deleteSubmission(s.id),
                        icon: const Icon(Icons.delete_outline_rounded,
                            color: Vi6Colors.wantedRed),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
