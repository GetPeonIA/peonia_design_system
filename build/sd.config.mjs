/**
 * Style Dictionary v4 configuration for Peonia design tokens.
 *
 * Generates:
 *   - peonia/flutter/lib/src/generated/tokens/*.dart  (Dart/Flutter)
 *
 * Peonia ships a single Flutter platform (no TS/CSS, no light/dark brand
 * split), so a single build pass over the primitives is enough. The --brand
 * flag is accepted for parity with the wedded pipeline.
 *
 * Source of truth: tokens/primitives/**‎/*.json (DTCG W3C format)
 */
import StyleDictionary from 'style-dictionary';
import { dartFormatter } from './formatters/dart.mjs';

// ── Register custom formatters ──────────────────────────────────────────────
StyleDictionary.registerFormat({ name: 'custom/dart', format: dartFormatter });

// ── File filter helpers ─────────────────────────────────────────────────────
const byPath0 = (key) => (token) => token.path[0] === key;

// ── Flutter token files ─────────────────────────────────────────────────────
const flutterFiles = [
  {
    destination: 'peonia_colors.dart',
    format: 'custom/dart',
    filter: byPath0('color'),
    options: { className: 'PeoniaColors' },
  },
  {
    destination: 'peonia_spacing.dart',
    format: 'custom/dart',
    filter: byPath0('spacing'),
    options: { className: 'PeoniaSpacing' },
  },
  {
    destination: 'peonia_radius.dart',
    format: 'custom/dart',
    filter: byPath0('radius'),
    options: { className: 'PeoniaRadius' },
  },
  {
    destination: 'peonia_shadows.dart',
    format: 'custom/dart',
    filter: byPath0('shadow'),
    options: { className: 'PeoniaShadows' },
  },
  {
    destination: 'peonia_motion.dart',
    format: 'custom/dart',
    filter: byPath0('motion'),
    options: { className: 'PeoniaMotion' },
  },
  {
    destination: 'peonia_typography.dart',
    format: 'custom/dart',
    filter: byPath0('textStyle'),
    options: { className: 'PeoniaTypography' },
  },
  {
    destination: 'peonia_gradients.dart',
    format: 'custom/dart',
    filter: (token) => ['gradient', 'themedGradient'].includes(token.path[0]),
    options: {
      className: 'PeoniaGradients',
      privateConstructor: true,
      colorClass: 'PeoniaColors',
    },
  },
];

// ── Multi-brand support ─────────────────────────────────────────────────────
// Pass --brand=<name> to build a specific brand's tokens. Defaults to 'peonia'.
const brand = process.argv.find(a => a.startsWith('--brand='))?.split('=')[1] ?? 'peonia';

// ── Build — single pass: primitives ─────────────────────────────────────────
const sd = new StyleDictionary({
  source: ['../tokens/primitives/**/*.json'],
  log: { verbosity: 'default', warnings: 'warn' },
  platforms: {
    flutter: {
      buildPath: '../peonia/flutter/lib/src/generated/tokens/',
      files: flutterFiles,
    },
  },
});

await sd.buildAllPlatforms();
console.log(`\n✓ Style Dictionary build complete (brand: ${brand}).`);
