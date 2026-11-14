import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Set with `--dart-define=DEX_EDITION=special` (see
/// scripts/build_special_edition.ps1). Empty in the normal app, which keeps the
/// black-and-bone look.
const String kDexEdition = String.fromEnvironment('DEX_EDITION');
const bool kSpecialEdition = kDexEdition != '';

/// One look for the special edition. Every style has its own picture, colors
/// and disc; the normal app uses [dexStandardStyle].
class DexStyle {
  const DexStyle({
    required this.id,
    required this.name,
    required this.hero,
    this.light = false,
    required this.bone,
    required this.boneDim,
    required this.boneStrong,
    required this.ink,
    required this.muted,
    required this.scene,
    required this.panelTop,
    required this.panelBottom,
    required this.pageSurface,
    required this.rail,
    required this.railDot,
    required this.titlePill,
    required this.navBg,
    required this.chip,
    required this.cardTop,
    required this.cardBottom,
    required this.fanCard,
    required this.bloom,
    required this.streak1,
    required this.streak2,
    required this.streak3,
    required this.streak4,
    required this.ember,
    required this.ornamentTint,
    required this.discSweep,
    required this.discWedges,
    required this.discFringe,
    this.primary,
    this.onPrimary,
    this.secondary,
    this.tertiary,
    this.surface,
    this.onSurface,
    this.onSurfaceVariant,
    this.containers = const [],
    this.outline,
    this.outlineVariant,
  });

  final String id;
  final String name;

  /// Asset picture shown behind the panel.
  final String hero;

  /// A light style swaps the whole app to the light scheme.
  final bool light;

  // Text and highlights. `bone` is the main text color and the fill of
  // selected pills; `ink` is the text drawn on that fill.
  final Color bone, boneDim, boneStrong, ink, muted;

  // Surfaces.
  final Color scene, panelTop, panelBottom, pageSurface, rail, railDot;
  final Color titlePill, navBg, chip, cardTop, cardBottom, fanCard;

  // Light around the focused disc, sparks, and the tint of the artwork.
  final Color bloom, streak1, streak2, streak3, streak4, ember, ornamentTint;

  // The disc.
  final List<Color> discSweep, discWedges, discFringe;

  // Material color scheme overrides (null keeps the Dex value).
  final Color? primary, onPrimary, secondary, tertiary;
  final Color? surface, onSurface, onSurfaceVariant, outline, outlineVariant;

  /// surfaceContainerLowest, Low, container, High, Highest (in that order).
  final List<Color> containers;
}

/// The normal app: black and bone.
const dexStandardStyle = DexStyle(
  id: 'standard',
  name: 'Dex',
  hero: '',
  bone: Color(0xFFF2F2F2),
  boneDim: Color(0xFFCFCFCF),
  boneStrong: Color(0xCCF2F2F2),
  ink: Color(0xFF0A0A0A),
  muted: Color(0xFF9A9A9E),
  scene: Color(0xFF080809),
  panelTop: Color(0xFF1F1F21),
  panelBottom: Color(0xFF141415),
  pageSurface: Color(0xFF19191B),
  rail: Color(0xFF232325),
  railDot: Color(0xFF38383A),
  titlePill: Color(0xFF262628),
  navBg: Color(0xCC2A2A2C),
  chip: Color(0xFF2E2E31),
  cardTop: Color(0xFF232326),
  cardBottom: Color(0xFF18181A),
  fanCard: Color(0xFF222225),
  bloom: Color(0x40FFFFFF),
  streak1: Color(0x55FF7AA8),
  streak2: Color(0x4478E8A0),
  streak3: Color(0x4478C8FF),
  streak4: Color(0x55C890FF),
  ember: Color(0xFFEFE6DD),
  ornamentTint: Color(0xFFEFE6DD),
  discSweep: [
    Color(0xFF151516),
    Color(0xFFB9B9BE),
    Color(0xFFF8F8FA),
    Color(0xFF3A3A3D),
    Color(0xFF101011),
    Color(0xFF8E8E93),
    Color(0xFFEDEDF0),
    Color(0xFF2A2A2D),
    Color(0xFF151516),
  ],
  discWedges: [
    Color(0x00FFFFFF),
    Color(0x99FF5FD2),
    Color(0x9973E6FF),
    Color(0x99C8FF7A),
    Color(0x99FFE066),
    Color(0x999B6BFF),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
    Color(0x88FF8FB8),
    Color(0x8878D8FF),
    Color(0x00FFFFFF),
  ],
  discFringe: [
    Color(0x00FFFFFF),
    Color(0x55FF8FB8),
    Color(0x5586E3FF),
    Color(0x55C6FFB0),
    Color(0x00FFFFFF),
  ],
);

/// Orange vinyl, plum glass: the reclining woman on a glowing record.
const dexGoldenHour = DexStyle(
  id: 'golden-hour',
  name: 'Golden Hour',
  hero: 'assets/edition/hero_golden.jpg',
  bone: Color(0xFFFFE6C7),
  boneDim: Color(0xFFE8C4A8),
  boneStrong: Color(0xCCFFE6C7),
  ink: Color(0xFF2B0E1C),
  muted: Color(0xFFD2A08E),
  scene: Color(0xFF14070F),
  panelTop: Color(0xE63D1A2C),
  panelBottom: Color(0xE6271020),
  pageSurface: Color(0xFF2A1220),
  rail: Color(0xFF3A1829),
  railDot: Color(0xFF5C2A42),
  titlePill: Color(0xFF3E1A2D),
  navBg: Color(0xCC3E1A2D),
  chip: Color(0xFF55233A),
  cardTop: Color(0xFF3A1829),
  cardBottom: Color(0xFF2A1220),
  fanCard: Color(0xFF33162A),
  bloom: Color(0x55FF7A30),
  streak1: Color(0x55FF6A2B),
  streak2: Color(0x44FFB347),
  streak3: Color(0x44FF4D6D),
  streak4: Color(0x55FFD08A),
  ember: Color(0xFFFFA45C),
  ornamentTint: Color(0xFFFFD9B0),
  discSweep: [
    Color(0xFF2A0F14),
    Color(0xFFFF7A2F),
    Color(0xFFFFC26B),
    Color(0xFF7A2A18),
    Color(0xFF1E0A10),
    Color(0xFFE8541F),
    Color(0xFFFFB45A),
    Color(0xFF4A1A14),
    Color(0xFF2A0F14),
  ],
  discWedges: [
    Color(0x00FFFFFF),
    Color(0x66FF5A2B),
    Color(0x66FFA24A),
    Color(0x66FF3D5E),
    Color(0x66FFD08A),
    Color(0x66FF7A2F),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
    Color(0x55FF8A4A),
    Color(0x55FFB070),
    Color(0x00FFFFFF),
  ],
  discFringe: [
    Color(0x00FFFFFF),
    Color(0x55FF6A2B),
    Color(0x55FFB347),
    Color(0x55FF4D6D),
    Color(0x00FFFFFF),
  ],
  primary: Color(0xFFFFE6C7),
  onPrimary: Color(0xFF2B0E1C),
  secondary: Color(0xFFD2A08E),
  tertiary: Color(0xFFFF8A3D),
  surface: Color(0xFF14070F),
  onSurface: Color(0xFFFFEFDD),
  onSurfaceVariant: Color(0xFFD2A08E),
  outline: Color(0xFF8A5A66),
  outlineVariant: Color(0xFF5A3347),
  containers: [
    Color(0xFF0E040A),
    Color(0xFF1E0C16),
    Color(0xFF2A1220),
    Color(0xFF361628),
    Color(0xFF451C33),
  ],
);

/// Cream paper, cherry red and ink: the DJ with the martini.
const dexMartini = DexStyle(
  id: 'martini',
  name: 'Martini Hour',
  hero: 'assets/edition/hero_martini.jpg',
  light: true,
  bone: Color(0xFF2A1B16),
  boneDim: Color(0xFF5A433A),
  boneStrong: Color(0xCC2A1B16),
  ink: Color(0xFFFAF1E2),
  muted: Color(0xFF8A6F63),
  scene: Color(0xFFE6DAC6),
  panelTop: Color(0xF2FAF4E8),
  panelBottom: Color(0xF2F0E4D0),
  pageSurface: Color(0xFFF5EDDD),
  rail: Color(0xFFE4D6C0),
  railDot: Color(0xFFD4C1A5),
  titlePill: Color(0xFFE4D6C0),
  navBg: Color(0xCCEADDC7),
  chip: Color(0xFFE0D0B8),
  cardTop: Color(0xFFF3E8D6),
  cardBottom: Color(0xFFE9DAC2),
  fanCard: Color(0xFFEFE2CC),
  bloom: Color(0x44C2182B),
  streak1: Color(0x55C2182B),
  streak2: Color(0x44D9A441),
  streak3: Color(0x44A3192A),
  streak4: Color(0x44503A30),
  ember: Color(0xFFB3202F),
  ornamentTint: Color(0xFF3A241C),
  discSweep: [
    Color(0xFF2A2A2A),
    Color(0xFFC9C9C9),
    Color(0xFFF6F6F6),
    Color(0xFF4A4A4A),
    Color(0xFF1E1E1E),
    Color(0xFF9A9A9A),
    Color(0xFFEDEDED),
    Color(0xFF3A3A3A),
    Color(0xFF2A2A2A),
  ],
  discWedges: [
    Color(0x00FFFFFF),
    Color(0x55C2182B),
    Color(0x00FFFFFF),
    Color(0x44D9A441),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
    Color(0x55A3192A),
    Color(0x00FFFFFF),
    Color(0x44D9A441),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
  ],
  discFringe: [
    Color(0x00FFFFFF),
    Color(0x55C2182B),
    Color(0x55D9A441),
    Color(0x55A3192A),
    Color(0x00FFFFFF),
  ],
  primary: Color(0xFFA3192A),
  onPrimary: Color(0xFFFFF4E6),
  secondary: Color(0xFF6B4A3E),
  tertiary: Color(0xFFC2182B),
  surface: Color(0xFFF5EDDD),
  onSurface: Color(0xFF2A1B16),
  onSurfaceVariant: Color(0xFF6B5348),
  outline: Color(0xFF9A8576),
  outlineVariant: Color(0xFFD8C9B3),
  containers: [
    Color(0xFFFBF5E9),
    Color(0xFFF1E7D5),
    Color(0xFFEADFCB),
    Color(0xFFE2D5BF),
    Color(0xFFD9CBB3),
  ],
);

/// Charcoal and smoke: the woman under the hat.
const dexNoir = DexStyle(
  id: 'noir',
  name: 'Noir',
  hero: 'assets/edition/hero_noir.jpg',
  bone: Color(0xFFEAE5DD),
  boneDim: Color(0xFFC9C3BA),
  boneStrong: Color(0xCCEAE5DD),
  ink: Color(0xFF151517),
  muted: Color(0xFF9C968E),
  scene: Color(0xFF1B1B1D),
  panelTop: Color(0xE62E2E31),
  panelBottom: Color(0xE6202023),
  pageSurface: Color(0xFF242427),
  rail: Color(0xFF303033),
  railDot: Color(0xFF47474B),
  titlePill: Color(0xFF333336),
  navBg: Color(0xCC333336),
  chip: Color(0xFF3C3C40),
  cardTop: Color(0xFF303033),
  cardBottom: Color(0xFF242427),
  fanCard: Color(0xFF2B2B2E),
  bloom: Color(0x33FFFFFF),
  streak1: Color(0x44FFFFFF),
  streak2: Color(0x33D8D2C8),
  streak3: Color(0x33B5AFA6),
  streak4: Color(0x44FFFFFF),
  ember: Color(0xFFD8D2C8),
  ornamentTint: Color(0xFFD8D2C8),
  discSweep: [
    Color(0xFF111112),
    Color(0xFF9A958E),
    Color(0xFFE6E1D9),
    Color(0xFF2E2E30),
    Color(0xFF0E0E0F),
    Color(0xFF77736D),
    Color(0xFFD6D1C9),
    Color(0xFF232325),
    Color(0xFF111112),
  ],
  discWedges: [
    Color(0x00FFFFFF),
    Color(0x33FFFFFF),
    Color(0x00FFFFFF),
    Color(0x22FFFFFF),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
    Color(0x33FFFFFF),
    Color(0x00FFFFFF),
    Color(0x22FFFFFF),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
  ],
  discFringe: [
    Color(0x00FFFFFF),
    Color(0x33FFFFFF),
    Color(0x22FFFFFF),
    Color(0x33FFFFFF),
    Color(0x00FFFFFF),
  ],
  primary: Color(0xFFEAE5DD),
  onPrimary: Color(0xFF151517),
  secondary: Color(0xFFB5AFA6),
  tertiary: Color(0xFF9C968E),
  surface: Color(0xFF1B1B1D),
  onSurface: Color(0xFFEAE5DD),
  onSurfaceVariant: Color(0xFF9C968E),
  outline: Color(0xFF77736D),
  outlineVariant: Color(0xFF47474B),
  containers: [
    Color(0xFF131314),
    Color(0xFF202023),
    Color(0xFF2A2A2D),
    Color(0xFF343437),
    Color(0xFF3F3F43),
  ],
);

/// Black, blood red and halftone: the star poster.
const dexRiot = DexStyle(
  id: 'riot',
  name: 'Riot',
  hero: 'assets/edition/hero_riot.jpg',
  bone: Color(0xFFF5F0EA),
  boneDim: Color(0xFFD6CFC6),
  boneStrong: Color(0xCCF5F0EA),
  ink: Color(0xFF0A0506),
  muted: Color(0xFFB07A7C),
  scene: Color(0xFF050303),
  panelTop: Color(0xE61C0B0D),
  panelBottom: Color(0xE60E0507),
  pageSurface: Color(0xFF150709),
  rail: Color(0xFF2A0C10),
  railDot: Color(0xFF4A1218),
  titlePill: Color(0xFF2E0D12),
  navBg: Color(0xCC2E0D12),
  chip: Color(0xFF3F1117),
  cardTop: Color(0xFF2A0C10),
  cardBottom: Color(0xFF170709),
  fanCard: Color(0xFF230A0E),
  bloom: Color(0x44D4141C),
  streak1: Color(0x66D4141C),
  streak2: Color(0x44FFFFFF),
  streak3: Color(0x55D4141C),
  streak4: Color(0x44FFFFFF),
  ember: Color(0xFFD4141C),
  ornamentTint: Color(0xFFE8DED6),
  discSweep: [
    Color(0xFF0A0405),
    Color(0xFFB01820),
    Color(0xFFF0E8E0),
    Color(0xFF2A0A0E),
    Color(0xFF080304),
    Color(0xFF8A1218),
    Color(0xFFE0D6CC),
    Color(0xFF1E0709),
    Color(0xFF0A0405),
  ],
  discWedges: [
    Color(0x00FFFFFF),
    Color(0x66D4141C),
    Color(0x00FFFFFF),
    Color(0x33FFFFFF),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
    Color(0x66D4141C),
    Color(0x00FFFFFF),
    Color(0x33FFFFFF),
    Color(0x00FFFFFF),
    Color(0x00FFFFFF),
  ],
  discFringe: [
    Color(0x00FFFFFF),
    Color(0x66D4141C),
    Color(0x44FFFFFF),
    Color(0x66D4141C),
    Color(0x00FFFFFF),
  ],
  primary: Color(0xFFD4141C),
  onPrimary: Color(0xFFFFF4EE),
  secondary: Color(0xFFD6CFC6),
  tertiary: Color(0xFFD4141C),
  surface: Color(0xFF080304),
  onSurface: Color(0xFFF5F0EA),
  onSurfaceVariant: Color(0xFFB07A7C),
  outline: Color(0xFF7A3A40),
  outlineVariant: Color(0xFF4A1218),
  containers: [
    Color(0xFF050203),
    Color(0xFF110607),
    Color(0xFF1C0A0D),
    Color(0xFF270D11),
    Color(0xFF331116),
  ],
);

const List<DexStyle> dexStyles = [dexMartini, dexGoldenHour, dexNoir, dexRiot];

/// The style in use. Changing it rebuilds the app's theme and the frame.
final ValueNotifier<DexStyle> dexStyle = ValueNotifier(
  kSpecialEdition ? dexMartini : dexStandardStyle,
);

const _styleKey = 'dex_edition_style';

/// Restores the style she picked last time.
Future<void> loadDexStyle() async {
  if (!kSpecialEdition) return;
  try {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_styleKey);
    for (final s in dexStyles) {
      if (s.id == id) dexStyle.value = s;
    }
  } catch (_) {}
}

/// Moves to the next style and remembers it.
Future<void> cycleDexStyle() async {
  if (!kSpecialEdition) return;
  final i = dexStyles.indexOf(dexStyle.value);
  final next = dexStyles[(i + 1) % dexStyles.length];
  dexStyle.value = next;
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_styleKey, next.id);
  } catch (_) {}
}

/// Colors of the Dex frame and its widgets, read from the current style.
abstract final class DexPalette {
  static DexStyle get _s => dexStyle.value;

  static Color get bone => _s.bone;
  static Color get boneDim => _s.boneDim;
  static Color get boneStrong => _s.boneStrong;
  static Color get ink => _s.ink;
  static Color get muted => _s.muted;
  static Color get scene => _s.scene;
  static Color get panelTop => _s.panelTop;
  static Color get panelBottom => _s.panelBottom;
  static Color get pageSurface => _s.pageSurface;
  static Color get rail => _s.rail;
  static Color get railDot => _s.railDot;
  static Color get titlePill => _s.titlePill;
  static Color get navBg => _s.navBg;
  static Color get chip => _s.chip;
  static Color get cardTop => _s.cardTop;
  static Color get cardBottom => _s.cardBottom;
  static Color get fanCard => _s.fanCard;
  static Color get bloom => _s.bloom;
  static Color get streak1 => _s.streak1;
  static Color get streak2 => _s.streak2;
  static Color get streak3 => _s.streak3;
  static Color get streak4 => _s.streak4;
  static Color get ember => _s.ember;
  static Color get ornamentTint => _s.ornamentTint;
  static List<Color> get discSweep => _s.discSweep;
  static List<Color> get discWedges => _s.discWedges;
  static List<Color> get discFringe => _s.discFringe;
}
