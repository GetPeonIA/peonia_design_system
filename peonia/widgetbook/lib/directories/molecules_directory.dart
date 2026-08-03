import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:system_design_peonia/system_design_peonia.dart';
import 'package:widgetbook/widgetbook.dart';

WidgetbookFolder moleculesDirectory() {
  return WidgetbookFolder(
    name: 'Molecules',
    children: [
      // ── PeoniaScaffold / PeoniaAppBar ─────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaScaffold',
        useCases: [
          WidgetbookUseCase(
            name: 'With PeoniaAppBar',
            builder: (context) => PeoniaScaffold(
              appBar: const PeoniaAppBar(title: 'Mi jardín'),
              body: Center(
                child: Text('Cuerpo de pantalla', style: PeoniaTypography.body),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'AppBar with actions',
            builder: (context) => PeoniaScaffold(
              appBar: PeoniaAppBar(
                title: 'Plantas',
                leading: const Icon(Icons.arrow_back),
                actions: [
                  PeoniaIconButton(
                    icon: Icons.add,
                    onPressed: () {},
                  ),
                ],
              ),
              body: Center(
                child: Text('Con acciones', style: PeoniaTypography.body),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'AppBar with custom title widget',
            builder: (context) => PeoniaScaffold(
              appBar: PeoniaAppBar(
                titleWidget: PeoniaGradientText(
                  text: 'peonIA',
                  gradient: PeoniaGradients.plant,
                  style: PeoniaTypography.title,
                ),
              ),
              body: Center(
                child: Text('Título con gradiente', style: PeoniaTypography.body),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaAlertDialog ─────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaAlertDialog',
        useCases: [
          WidgetbookUseCase(
            name: 'Confirm delete',
            builder: (context) => Scaffold(
              body: Center(
                child: Builder(
                  builder: (ctx) => PeoniaButton(
                    label: 'Eliminar planta',
                    variant: PeoniaButtonVariant.destructive,
                    onPressed: () => PeoniaAlertDialog.show(
                      ctx,
                      title: 'Eliminar planta',
                      message: '¿Seguro que quieres eliminar esta planta? Esta acción no se puede deshacer.',
                      confirmLabel: 'Eliminar',
                      cancelLabel: 'Cancelar',
                      onConfirm: () => Navigator.of(ctx).pop(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaSwitchRow ───────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaSwitchRow',
        useCases: [
          WidgetbookUseCase(
            name: 'Without subtitle',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaSwitchRow(
                label: 'Riego automático',
                value: true,
                onChanged: (_) {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With subtitle',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaSwitchRow(
                label: 'Notificaciones push',
                subtitle: 'Avisos de riego y alertas de salud',
                value: false,
                onChanged: (_) {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With icon',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaSwitchRow(
                label: 'Modo nocturno',
                subtitle: 'Activa el riego entre las 22:00 y las 06:00',
                value: true,
                icon: Icons.bedtime_outlined,
                iconTone: PeoniaBadgeTone.info,
                onChanged: (_) {},
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaImageOverlay ────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaImageOverlay',
        useCases: [
          WidgetbookUseCase(
            name: 'Default gradient overlay',
            builder: (context) => SizedBox(
              height: 200,
              child: PeoniaImageOverlay(
                imageProvider: const _SolidColorImageProvider(
                  PeoniaColors.green200,
                  Size(400, 200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      'Monstera deliciosa',
                      style: PeoniaTypography.title.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Custom gradient',
            builder: (context) => SizedBox(
              height: 200,
              child: PeoniaImageOverlay(
                imageProvider: const _SolidColorImageProvider(
                  PeoniaColors.blue200,
                  Size(400, 200),
                ),
                gradient: PeoniaGradients.accent(Theme.of(context).brightness),
                child: Center(
                  child: Text(
                    'Gradiente personalizado',
                    style: PeoniaTypography.body.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'No child',
            builder: (context) => const SizedBox(
              height: 200,
              child: PeoniaImageOverlay(
                imageProvider: _SolidColorImageProvider(
                  PeoniaColors.peony300,
                  Size(400, 200),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaTipChip ─────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaTipChip',
        useCases: [
          WidgetbookUseCase(
            name: 'All tones',
            builder: (context) => Center(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: PeoniaBadgeTone.values.map((tone) {
                  return PeoniaTipChip(
                    label: tone.name,
                    tone: tone,
                  );
                }).toList(),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Custom color',
            builder: (context) => Center(
              child: PeoniaTipChip(
                label: 'Marca personalizada',
                color: PeoniaColors.peony500,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With icon',
            builder: (context) => Center(
              child: PeoniaTipChip(
                label: 'Consejos de riego',
                icon: Icons.lightbulb_outline,
                tone: PeoniaBadgeTone.info,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Tappable',
            builder: (context) => Center(
              child: PeoniaTipChip(
                label: 'Filtrar',
                icon: Icons.filter_list,
                onTap: () {},
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaProfileAvatar ───────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaProfileAvatar',
        useCases: [
          WidgetbookUseCase(
            name: 'Avatar only',
            builder: (context) => const Center(
              child: PeoniaProfileAvatar(name: 'María Pérez'),
            ),
          ),
          WidgetbookUseCase(
            name: 'With name',
            builder: (context) => const Center(
              child: PeoniaProfileAvatar(
                name: 'Jorge López',
                showName: true,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With name and subtitle',
            builder: (context) => const Center(
              child: PeoniaProfileAvatar(
                name: 'Ana García',
                showName: true,
                subtitle: 'Propietaria del jardín',
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaStepProgressIndicator ───────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaStepProgressIndicator',
        useCases: [
          WidgetbookUseCase(
            name: 'Step 1 of 4',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaStepProgressIndicator(
                steps: 4,
                currentStep: 0,
                labels: const ['Jardín', 'Planta', 'Dispositivo', 'Confirmar'],
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Step 2 of 4',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaStepProgressIndicator(
                steps: 4,
                currentStep: 1,
                labels: const ['Jardín', 'Planta', 'Dispositivo', 'Confirmar'],
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Completed',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaStepProgressIndicator(
                steps: 4,
                currentStep: 4,
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaExpandableDescription ───────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaExpandableDescription',
        useCases: [
          WidgetbookUseCase(
            name: 'Long text',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaExpandableDescription(
                text:
                    'La Monstera deliciosa, también conocida como costilla de Adán, es una planta tropical de interior muy popular por su follaje grande y decorativo con hendiduras características. Prefiere luz indirecta brillante y riegos moderados dejando secar el sustrato entre riegos. Es ideal para interiores con buena humedad ambiental y temperaturas superiores a 15°C.',
                expandLabel: 'Ver más',
                collapseLabel: 'Ver menos',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Short text (no expand needed)',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaExpandableDescription(
                text: 'Planta de interior resistente y fácil de cuidar.',
                expandLabel: 'Ver más',
                collapseLabel: 'Ver menos',
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaModalBottomSheet ────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaModalBottomSheet',
        useCases: [
          WidgetbookUseCase(
            name: 'Show bottom sheet',
            builder: (context) => Scaffold(
              body: Center(
                child: Builder(
                  builder: (ctx) => PeoniaButton(
                    label: 'Abrir opciones',
                    icon: Icons.tune,
                    onPressed: () => PeoniaModalBottomSheet.show(
                      ctx,
                      title: 'Opciones de riego',
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PeoniaSwitchRow(
                            label: 'Riego automático',
                            value: true,
                            onChanged: (_) {},
                          ),
                          const SizedBox(height: 16),
                          PeoniaSwitchRow(
                            label: 'Notificaciones',
                            value: false,
                            onChanged: (_) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaBottomNav ───────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaBottomNav',
        useCases: [
          WidgetbookUseCase(
            name: 'Interactive',
            builder: (context) => _BottomNavStory(),
          ),
        ],
      ),

      // ── PeoniaEmptyState ──────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaEmptyState',
        useCases: [
          WidgetbookUseCase(
            name: 'With action',
            builder: (context) => PeoniaEmptyState(
              icon: Icons.local_florist_outlined,
              title: 'Sin plantas todavía',
              message: 'Añade tu primera planta para empezar a monitorizar.',
              action: PeoniaButton(
                label: 'Añadir planta',
                icon: Icons.add,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Without action',
            builder: (context) => const PeoniaEmptyState(
              icon: Icons.notifications_off_outlined,
              title: 'Sin alertas',
              message: 'Todo está en orden. No hay alertas activas.',
            ),
          ),
        ],
      ),

      // ── PeoniaErrorState ──────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaErrorState',
        useCases: [
          WidgetbookUseCase(
            name: 'Network error',
            builder: (context) => PeoniaErrorState(
              message: 'No se pudo conectar al servidor. Comprueba tu conexión.',
              retryLabel: 'Reintentar',
              onRetry: () {},
            ),
          ),
        ],
      ),

      // ── PeoniaFilterChipGroup ─────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaFilterChipGroup',
        useCases: [
          WidgetbookUseCase(
            name: 'Interactive',
            builder: (context) => const _FilterChipGroupStory(),
          ),
        ],
      ),

      // ── PeoniaInfoRow ─────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaInfoRow',
        useCases: [
          WidgetbookUseCase(
            name: 'Simple',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaInfoRow(
                icon: Icons.water_drop_outlined,
                label: 'Último riego',
                value: 'Hace 2 horas',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With value color',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaInfoRow(
                icon: Icons.thermostat_outlined,
                label: 'Temperatura',
                value: '28.5°C',
                valueColor: PeoniaColors.orange500,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With trailing badge',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaInfoRow(
                icon: Icons.battery_charging_full_outlined,
                label: 'Batería dispositivo',
                value: '82%',
                trailing: PeoniaBadge(
                  label: 'OK',
                  tone: PeoniaBadgeTone.success,
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaListTile ────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaListTile',
        useCases: [
          WidgetbookUseCase(
            name: 'Neutral',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaListTile(
                leading: Icons.info_outline,
                title: 'Información del sistema',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Success with subtitle',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaListTile(
                leading: Icons.check_circle_outline,
                title: 'Riego completado',
                subtitle: 'Hoy a las 08:30 — 250ml',
                tone: PeoniaBadgeTone.success,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Warning tappable',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaListTile(
                leading: Icons.water_drop_outlined,
                title: 'Humedad baja',
                subtitle: 'El sensor reporta 18% — regar pronto',
                tone: PeoniaBadgeTone.warning,
                onTap: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Error',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaListTile(
                leading: Icons.error_outline,
                title: 'Sensor desconectado',
                subtitle: 'Sin datos desde hace 6 horas',
                tone: PeoniaBadgeTone.error,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With trailing badge',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaListTile(
                leading: Icons.schedule,
                title: 'Próximo riego',
                subtitle: 'Mañana a las 07:00',
                tone: PeoniaBadgeTone.info,
                trailing: PeoniaBadge(
                  label: 'Programado',
                  tone: PeoniaBadgeTone.info,
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaStatTile ────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaStatTile',
        useCases: [
          WidgetbookUseCase(
            name: 'Temperature',
            builder: (context) => Center(
              child: PeoniaStatTile(
                icon: Icons.thermostat_outlined,
                value: '24.5°C',
                label: 'Temperatura',
                color: PeoniaColors.orange500,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Humidity',
            builder: (context) => Center(
              child: PeoniaStatTile(
                icon: Icons.water_drop_outlined,
                value: '65%',
                label: 'Humedad',
                color: PeoniaColors.blue500,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Light level',
            builder: (context) => const Center(
              child: PeoniaStatTile(
                icon: Icons.wb_sunny_outlined,
                value: '3200 lux',
                label: 'Luminosidad',
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

// ── Private story widgets ─────────────────────────────────────────────────────

class _BottomNavStory extends StatefulWidget {
  @override
  State<_BottomNavStory> createState() => _BottomNavStoryState();
}

class _BottomNavStoryState extends State<_BottomNavStory> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Pantalla ${_index + 1}',
          style: PeoniaTypography.headline,
        ),
      ),
      bottomNavigationBar: PeoniaBottomNav(
        currentIndex: _index,
        onSelected: (i) => setState(() => _index = i),
        items: const [
          PeoniaBottomNavItem(icon: Icons.home_outlined, selectedIcon: Icons.home, label: 'Inicio'),
          PeoniaBottomNavItem(icon: Icons.local_florist_outlined, selectedIcon: Icons.local_florist, label: 'Plantas'),
          PeoniaBottomNavItem(icon: Icons.notifications_outlined, selectedIcon: Icons.notifications, label: 'Alertas'),
          PeoniaBottomNavItem(icon: Icons.settings_outlined, selectedIcon: Icons.settings, label: 'Ajustes'),
        ],
      ),
    );
  }
}

class _FilterChipGroupStory extends StatefulWidget {
  const _FilterChipGroupStory();

  @override
  State<_FilterChipGroupStory> createState() => _FilterChipGroupStoryState();
}

class _FilterChipGroupStoryState extends State<_FilterChipGroupStory> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: PeoniaFilterChipGroup(
        allLabel: 'Todas',
        selectedKey: _selected,
        onSelected: (key) => setState(() => _selected = key),
        items: const [
          PeoniaFilterItem(key: 'interior', label: 'Interior'),
          PeoniaFilterItem(key: 'exterior', label: 'Exterior'),
          PeoniaFilterItem(key: 'suculentas', label: 'Suculentas'),
          PeoniaFilterItem(key: 'tropicales', label: 'Tropicales'),
        ],
      ),
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

/// A placeholder [ImageProvider] that paints a solid [color] rectangle.
///
/// Used instead of network images so widgetbook stories remain offline-safe.
class _SolidColorImageProvider extends ImageProvider<_SolidColorImageProvider> {
  const _SolidColorImageProvider(this.color, this.size);

  final Color color;
  final Size size;

  @override
  Future<_SolidColorImageProvider> obtainKey(ImageConfiguration config) =>
      SynchronousFuture<_SolidColorImageProvider>(this);

  @override
  ImageStreamCompleter loadImage(
    _SolidColorImageProvider key,
    ImageDecoderCallback decode,
  ) {
    return OneFrameImageStreamCompleter(
      _buildImageInfo(key.color, key.size),
    );
  }

  static Future<ImageInfo> _buildImageInfo(Color color, Size size) async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = color,
    );
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      size.width.toInt(),
      size.height.toInt(),
    );
    return ImageInfo(image: image);
  }

  @override
  bool operator ==(Object other) =>
      other is _SolidColorImageProvider &&
      other.color == color &&
      other.size == size;

  @override
  int get hashCode => Object.hash(color, size);
}
