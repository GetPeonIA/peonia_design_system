import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'directories/atoms_directory.dart';
import 'directories/molecules_directory.dart';
import 'directories/tokens_directory.dart';
import 'theme.dart';

void main() {
  runApp(const PeoniaWidgetbook());
}

class PeoniaWidgetbook extends StatelessWidget {
  const PeoniaWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        tokensDirectory(),
        atomsDirectory(),
        moleculesDirectory(),
      ],
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(
              name: 'Light',
              data: PeoniaWidgetbookTheme.light(),
            ),
            WidgetbookTheme(
              name: 'Dark',
              data: PeoniaWidgetbookTheme.dark(),
            ),
          ],
        ),
        TextScaleAddon(min: 1.0, max: 2.0),
        ViewportAddon([
          IosViewports.iPhone13,
          IosViewports.iPadPro11Inches,
          AndroidViewports.samsungGalaxyS20,
        ]),
        AlignmentAddon(),
        GridAddon(),
      ],
    );
  }
}
