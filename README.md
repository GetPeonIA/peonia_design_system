# PeonIA Design System

Monorepo for PeonIA's design systems (Flutter).

Design tokens are authored once in `tokens/` (DTCG W3C format, the source of
truth) and compiled to Dart by the Style Dictionary pipeline in `build/`.

## Structure

```
peonia_design_system/
  tokens/                  # DTCG W3C JSON tokens — source of truth
    primitives/            # color, spacing, radius, shadow, motion, typography, gradients
  build/                   # Style Dictionary v4 build pipeline (npm workspace)
  peonia/                  # Peonia design system
    flutter/               # Dart/Flutter package — pub.dev compatible
    widgetbook/            # Widgetbook component explorer
  docs/                    # Consumption guides
```

## Design Systems

| System   | Status | Description |
|----------|--------|-------------|
| `peonia` | Active | Peonia — automatic irrigation: nature green + water blue, Flutter |

## Development

### Build tokens (DTCG JSON → Dart)
```bash
npm install
npm run build            # same as build:peonia
npm run build:peonia
```

Regenerates `peonia/flutter/lib/src/generated/tokens/*.dart` from `tokens/`.

### Flutter (per system)
```bash
cd peonia/flutter
flutter pub get
flutter test
```

### Widgetbook (component explorer)
```bash
cd peonia/widgetbook
flutter pub get
flutter run
```
