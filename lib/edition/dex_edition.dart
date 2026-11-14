import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mornye/theme/dex_palette.dart';

/// Personal details for a special edition, read from `assets/edition/edition.json`
/// and `assets/edition/photos/`. Nothing here is used in the normal app.
class DexEditionConfig {
  const DexEditionConfig({
    this.title = 'Golden Hour',
    this.herName = '',
    this.since,
    this.anniversaryMonth,
    this.anniversaryDay,
    this.notes = const [],
    this.photos = const [],
    this.captions = const {},
  });

  final String title;
  final String herName;
  final DateTime? since;

  /// The anniversary as month and day (it repeats every year).
  final int? anniversaryMonth;
  final int? anniversaryDay;
  final List<String> notes;
  final List<String> photos;

  /// Photo file name (e.g. `01.jpg`) to caption.
  final Map<String, String> captions;

  int? get daysTogether =>
      since == null ? null : DateTime.now().difference(since!).inDays + 1;

  /// Days until the next anniversary; 0 on the day itself.
  int? get daysToAnniversary {
    final m = anniversaryMonth;
    final d = anniversaryDay;
    if (m == null || d == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    var next = DateTime(today.year, m, d);
    if (next.isBefore(today)) next = DateTime(today.year + 1, m, d);
    return next.difference(today).inDays;
  }
}

final ValueNotifier<DexEditionConfig?> dexEdition = ValueNotifier(null);
bool _loading = false;

/// Loads the edition's details once. Missing files are fine: the edition then
/// shows only its colors and artwork.
Future<void> loadDexEdition() async {
  if (!kSpecialEdition || dexEdition.value != null || _loading) return;
  _loading = true;
  await loadDexStyle();
  var title = 'Golden Hour';
  var herName = '';
  DateTime? since;
  int? anniversaryMonth;
  int? anniversaryDay;
  var notes = <String>[];
  var captions = <String, String>{};
  try {
    final raw = await rootBundle.loadString('assets/edition/edition.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    title = (json['title'] as String?) ?? title;
    herName = (json['herName'] as String?) ?? '';
    final s = json['since'] as String?;
    if (s != null && s.isNotEmpty) since = DateTime.tryParse(s);
    final ann = json['anniversary'] as String?;
    final parts = ann?.split('-');
    if (parts != null && parts.length == 2) {
      final m = int.tryParse(parts[0]);
      final d = int.tryParse(parts[1]);
      if (m != null && d != null && m >= 1 && m <= 12 && d >= 1 && d <= 31) {
        anniversaryMonth = m;
        anniversaryDay = d;
      }
    }
    notes = [
      for (final n in (json['notes'] as List<dynamic>? ?? const []))
        if (n is String && n.trim().isNotEmpty) n.trim(),
    ];
    captions = {
      for (final e
          in (json['captions'] as Map<String, dynamic>? ?? const {}).entries)
        e.key: e.value.toString(),
    };
  } catch (_) {}
  var photos = <String>[];
  try {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    photos =
        manifest
            .listAssets()
            .where(
              (a) =>
                  a.startsWith('assets/edition/photos/') &&
                  RegExp(
                    r'\.(jpe?g|png|webp)$',
                    caseSensitive: false,
                  ).hasMatch(a),
            )
            .toList()
          ..sort();
  } catch (_) {}
  dexEdition.value = DexEditionConfig(
    title: title,
    herName: herName,
    since: since,
    anniversaryMonth: anniversaryMonth,
    anniversaryDay: anniversaryDay,
    notes: notes,
    photos: photos,
    captions: captions,
  );
}

/// The illustration of the current style, behind the glass panel.
class DexEditionHero extends StatelessWidget {
  const DexEditionHero({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<DexStyle>(
    valueListenable: dexStyle,
    builder: (context, style, _) => Stack(
      fit: StackFit.expand,
      children: [
        if (style.hero.isNotEmpty)
          Opacity(
            opacity: style.light ? 0.38 : 0.55,
            child: Image.asset(
              style.hero,
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                style.scene.withValues(alpha: 0.9),
                style.scene.withValues(alpha: 0.0),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

/// "For <name>" and the day count, at the top of Home.
class DexEditionHeader extends StatelessWidget {
  const DexEditionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kSpecialEdition) return const SizedBox.shrink();
    return ValueListenableBuilder<DexEditionConfig?>(
      valueListenable: dexEdition,
      builder: (context, cfg, _) {
        if (cfg == null) return const SizedBox.shrink();
        final days = cfg.daysTogether;
        final toAnniversary = cfg.daysToAnniversary;

        return Padding(
          padding: const EdgeInsets.fromLTRB(0, 4, 0, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                dexStyle.value.name.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                  color: DexPalette.muted,
                ),
              ),
              const Spacer(),
              if (days != null || toAnniversary != null)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: DexPalette.chip,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Text(
                      days != null
                          ? 'Day $days together'
                          : (toAnniversary == 0
                                ? 'Happy anniversary'
                                : 'Anniversary in $toAnniversary days'),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: DexPalette.bone,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// A row of tilted polaroids from `assets/edition/photos/`. Falls back to the
/// hero illustration when there are no photos yet.
class DexMemories extends StatelessWidget {
  const DexMemories({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kSpecialEdition) return const SizedBox.shrink();
    return ValueListenableBuilder<DexEditionConfig?>(
      valueListenable: dexEdition,
      builder: (context, cfg, _) {
        if (cfg == null) return const SizedBox.shrink();
        final photos = cfg.photos.isEmpty ? [dexStyle.value.hero] : cfg.photos;
        return Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text(
                  'MEMORIES',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w700,
                    color: DexPalette.muted,
                  ),
                ),
              ),
              SizedBox(
                height: 262,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  itemCount: photos.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 18),
                  itemBuilder: (context, i) {
                    final path = photos[i];
                    final name = path.split('/').last;
                    return Transform.rotate(
                      angle: (i.isEven ? -1 : 1) * 0.035,
                      child: _Polaroid(
                        asset: path,
                        caption: cfg.captions[name] ?? '',
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Polaroid extends StatelessWidget {
  const _Polaroid({required this.asset, required this.caption});

  final String asset;
  final String caption;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: DexPalette.bone,
      borderRadius: BorderRadius.circular(4),
      boxShadow: const [
        BoxShadow(
          color: Color(0x88000000),
          blurRadius: 16,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 140,
            height: 190,
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.35),
              cacheWidth: 420,
              errorBuilder: (_, _, _) => ColoredBox(color: DexPalette.chip),
            ),
          ),
          SizedBox(
            height: 28,
            width: 140,
            child: Center(
              child: Text(
                caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: DexPalette.ink,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Shows one of the hidden notes. Called when the playing disc is held down.
void showDexNote(BuildContext context) {
  final notes = dexEdition.value?.notes ?? const <String>[];
  if (notes.isEmpty) return;
  final note = notes[math.Random().nextInt(notes.length)];
  showDialog<void>(
    context: context,
    barrierColor: const Color(0x99000000),
    builder: (context) => Dialog(
      backgroundColor: DexPalette.cardTop,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 26, 28, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite, color: Color(0xFFFF6A5C), size: 28),
            const SizedBox(height: 14),
            Text(
              note,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                height: 1.4,
                fontStyle: FontStyle.italic,
                color: DexPalette.bone,
              ),
            ),
            const SizedBox(height: 18),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('close'),
            ),
          ],
        ),
      ),
    ),
  );
}
