# Consuming peonia_design_system

## peonia app (Flutter)

### Today — path dependency

The app consumes the design system from a local checkout. In `pubspec.yaml`:

```yaml
system_design_peonia:
  path: ../peonia_design_system/peonia/flutter   # adjust to your checkout layout
```

Then import the barrel everywhere:

```dart
import 'package:system_design_peonia/system_design_peonia.dart';
```

### Once the repo is published — git ref

Point the dependency at the git repo, pinning a tag and the package path
(check `git ls-remote --tags origin` for the latest tag):

```yaml
system_design_peonia:
  git:
    url: git@github.com:<org>/peonia_design_system.git
    ref: v1.0.0        # update to latest tag
    path: peonia/flutter
```

## Tokens

`system_design_peonia` exposes generated token classes (`PeoniaColors`,
`PeoniaSpacing`, `PeoniaRadius`, `PeoniaShadows`, `PeoniaMotion`,
`PeoniaTypography`, `PeoniaGradients`). They are compiled from
`tokens/primitives/*.json` (DTCG W3C format, the source of truth) by the
Style Dictionary pipeline — never edit `lib/src/generated/tokens/` by hand;
run `npm run build` at the repo root instead.

## Widgetbook

The component explorer lives in `peonia/widgetbook` and consumes the package
via a `../flutter` path dependency:

```bash
cd peonia/widgetbook
flutter pub get
flutter run
```

## Note on app migration

Migrating the PeonIA app from the legacy `peonia_system_design` checkout to
this repo is a later phase and is intentionally out of scope here. The
package keeps the name `system_design_peonia` and the exact same public API,
so the switch is a `pubspec.yaml` path change only.
