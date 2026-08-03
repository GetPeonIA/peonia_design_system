import 'package:flutter/material.dart';
import 'package:system_design_peonia/system_design_peonia.dart';
import 'package:widgetbook/widgetbook.dart';

WidgetbookFolder tokensDirectory() {
  return WidgetbookFolder(
    name: 'Tokens',
    children: [
      WidgetbookComponent(
        name: 'Colors',
        useCases: [
          WidgetbookUseCase(
            name: 'Green palette',
            builder: (context) => const _ColorPalette(
              title: 'Green',
              swatches: [
                _Swatch('green50', PeoniaColors.green50),
                _Swatch('green100', PeoniaColors.green100),
                _Swatch('green200', PeoniaColors.green200),
                _Swatch('green300', PeoniaColors.green300),
                _Swatch('green400', PeoniaColors.green400),
                _Swatch('green500', PeoniaColors.green500),
                _Swatch('green600', PeoniaColors.green600),
                _Swatch('green700', PeoniaColors.green700),
                _Swatch('green800', PeoniaColors.green800),
                _Swatch('green900', PeoniaColors.green900),
              ],
            ),
          ),
          WidgetbookUseCase(
            name: 'Blue palette',
            builder: (context) => const _ColorPalette(
              title: 'Blue',
              swatches: [
                _Swatch('blue50', PeoniaColors.blue50),
                _Swatch('blue100', PeoniaColors.blue100),
                _Swatch('blue200', PeoniaColors.blue200),
                _Swatch('blue300', PeoniaColors.blue300),
                _Swatch('blue400', PeoniaColors.blue400),
                _Swatch('blue500', PeoniaColors.blue500),
                _Swatch('blue600', PeoniaColors.blue600),
                _Swatch('blue700', PeoniaColors.blue700),
                _Swatch('blue800', PeoniaColors.blue800),
                _Swatch('blue900', PeoniaColors.blue900),
              ],
            ),
          ),
          WidgetbookUseCase(
            name: 'Orange palette',
            builder: (context) => const _ColorPalette(
              title: 'Orange',
              swatches: [
                _Swatch('orange50', PeoniaColors.orange50),
                _Swatch('orange100', PeoniaColors.orange100),
                _Swatch('orange200', PeoniaColors.orange200),
                _Swatch('orange300', PeoniaColors.orange300),
                _Swatch('orange400', PeoniaColors.orange400),
                _Swatch('orange500', PeoniaColors.orange500),
                _Swatch('orange600', PeoniaColors.orange600),
                _Swatch('orange700', PeoniaColors.orange700),
                _Swatch('orange800', PeoniaColors.orange800),
                _Swatch('orange900', PeoniaColors.orange900),
              ],
            ),
          ),
          WidgetbookUseCase(
            name: 'Neutral palette',
            builder: (context) => const _ColorPalette(
              title: 'Neutral',
              swatches: [
                _Swatch('neutral50', PeoniaColors.neutral50),
                _Swatch('neutral100', PeoniaColors.neutral100),
                _Swatch('neutral200', PeoniaColors.neutral200),
                _Swatch('neutral300', PeoniaColors.neutral300),
                _Swatch('neutral400', PeoniaColors.neutral400),
                _Swatch('neutral500', PeoniaColors.neutral500),
                _Swatch('neutral600', PeoniaColors.neutral600),
                _Swatch('neutral700', PeoniaColors.neutral700),
                _Swatch('neutral800', PeoniaColors.neutral800),
                _Swatch('neutral900', PeoniaColors.neutral900),
              ],
            ),
          ),
          WidgetbookUseCase(
            name: 'Peony & Red',
            builder: (context) => const _ColorPalette(
              title: 'Brand',
              swatches: [
                _Swatch('peony300', PeoniaColors.peony300),
                _Swatch('peony500', PeoniaColors.peony500),
                _Swatch('peony700', PeoniaColors.peony700),
                _Swatch('red500', PeoniaColors.red500),
                _Swatch('red600', PeoniaColors.red600),
              ],
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Typography',
        useCases: [
          WidgetbookUseCase(
            name: 'Scale',
            builder: (context) => const _TypographyScale(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Spacing',
        useCases: [
          WidgetbookUseCase(
            name: 'Scale',
            builder: (context) => const _SpacingScale(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Gradients',
        useCases: [
          WidgetbookUseCase(
            name: 'All gradients',
            builder: (context) => _GradientsShowcase(),
          ),
        ],
      ),
    ],
  );
}

// ── Private helpers ───────────────────────────────────────────────────────────

class _Swatch {
  const _Swatch(this.name, this.color);
  final String name;
  final Color color;
}

class _ColorPalette extends StatelessWidget {
  const _ColorPalette({required this.title, required this.swatches});
  final String title;
  final List<_Swatch> swatches;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: PeoniaTypography.headline),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: swatches.map(_SwatchCard.new).toList(),
          ),
        ],
      ),
    );
  }
}

class _SwatchCard extends StatelessWidget {
  const _SwatchCard(this.swatch);
  final _Swatch swatch;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 56,
          decoration: BoxDecoration(
            color: swatch.color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black12),
          ),
        ),
        const SizedBox(height: 4),
        Text(swatch.name, style: PeoniaTypography.caption),
      ],
    );
  }
}

class _TypographyScale extends StatelessWidget {
  const _TypographyScale();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('displayL — 57/w400', style: PeoniaTypography.displayL),
          const Divider(),
          Text('displayM — 45/w400', style: PeoniaTypography.displayM),
          const Divider(),
          Text('headline — 24/w600', style: PeoniaTypography.headline),
          const Divider(),
          Text('title — 18/w600', style: PeoniaTypography.title),
          const Divider(),
          Text('titleSmall — 14/w600', style: PeoniaTypography.titleSmall),
          const Divider(),
          Text('body — 16/w400', style: PeoniaTypography.body),
          const Divider(),
          Text('bodySmall — 14/w400', style: PeoniaTypography.bodySmall),
          const Divider(),
          Text('label — 12/w500', style: PeoniaTypography.label),
          const Divider(),
          Text('caption — 11/w400', style: PeoniaTypography.caption),
        ],
      ),
    );
  }
}

class _SpacingScale extends StatelessWidget {
  const _SpacingScale();

  @override
  Widget build(BuildContext context) {
    const items = [
      ('xxs', PeoniaSpacing.xxs),
      ('xs', PeoniaSpacing.xs),
      ('sm', PeoniaSpacing.sm),
      ('md', PeoniaSpacing.md),
      ('lg', PeoniaSpacing.lg),
      ('xl', PeoniaSpacing.xl),
      ('xxl', PeoniaSpacing.xxl),
      ('pagePadding', PeoniaSpacing.pagePadding),
      ('touchTarget', PeoniaSpacing.touchTarget),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(item.$1, style: PeoniaTypography.label),
                ),
                Container(
                  width: item.$2,
                  height: 24,
                  color: PeoniaColors.green500.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 8),
                Text('${item.$2.toInt()}px', style: PeoniaTypography.caption),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _GradientsShowcase extends StatelessWidget {
  const _GradientsShowcase();

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final items = [
      ('water', PeoniaGradients.water),
      ('plant', PeoniaGradients.plant),
      ('peony', PeoniaGradients.peony),
      ('overlay', PeoniaGradients.overlay),
      ('overlayTop', PeoniaGradients.overlayTop),
      ('scaffold', PeoniaGradients.scaffold(brightness)),
      ('accent', PeoniaGradients.accent(brightness)),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: items.map((item) {
          return Column(
            children: [
              Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  gradient: item.$2,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black12),
                ),
              ),
              const SizedBox(height: 4),
              Text(item.$1, style: PeoniaTypography.caption),
            ],
          );
        }).toList(),
      ),
    );
  }
}
