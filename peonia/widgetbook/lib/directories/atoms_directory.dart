import 'package:flutter/material.dart';
import 'package:system_design_peonia/system_design_peonia.dart';
import 'package:widgetbook/widgetbook.dart';

WidgetbookFolder atomsDirectory() {
  return WidgetbookFolder(
    name: 'Atoms',
    children: [
      // ── PeoniaButton ──────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaButton',
        useCases: [
          WidgetbookUseCase(
            name: 'Primary',
            builder: (context) => Center(
              child: PeoniaButton(label: 'Regar ahora', onPressed: () {}),
            ),
          ),
          WidgetbookUseCase(
            name: 'Secondary',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Ver historial',
                variant: PeoniaButtonVariant.secondary,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Ghost',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Cancelar',
                variant: PeoniaButtonVariant.ghost,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Destructive',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Eliminar planta',
                variant: PeoniaButtonVariant.destructive,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With icon',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Añadir planta',
                icon: Icons.add,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Loading',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Guardando...',
                isLoading: true,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Disabled',
            builder: (context) => const Center(
              child: PeoniaButton(label: 'Sin conexión'),
            ),
          ),
          WidgetbookUseCase(
            name: 'Expanded',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaButton(
                label: 'Iniciar riego',
                expanded: true,
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaBadge ───────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaBadge',
        useCases: [
          WidgetbookUseCase(
            name: 'Neutral',
            builder: (context) => const Center(
              child: PeoniaBadge(label: 'Sin datos'),
            ),
          ),
          WidgetbookUseCase(
            name: 'Success',
            builder: (context) => const Center(
              child: PeoniaBadge(
                label: 'Saludable',
                tone: PeoniaBadgeTone.success,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Warning',
            builder: (context) => const Center(
              child: PeoniaBadge(
                label: 'Revisar',
                tone: PeoniaBadgeTone.warning,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Error',
            builder: (context) => const Center(
              child: PeoniaBadge(
                label: 'Crítico',
                tone: PeoniaBadgeTone.error,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Info',
            builder: (context) => const Center(
              child: PeoniaBadge(
                label: 'Programado',
                tone: PeoniaBadgeTone.info,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With icon',
            builder: (context) => const Center(
              child: PeoniaBadge(
                label: 'Activo',
                tone: PeoniaBadgeTone.success,
                icon: Icons.check_circle_outline,
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaChip ────────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaChip',
        useCases: [
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => const Center(
              child: PeoniaChip(label: 'Interior'),
            ),
          ),
          WidgetbookUseCase(
            name: 'With icon',
            builder: (context) => const Center(
              child: PeoniaChip(label: 'Cactus', icon: Icons.spa),
            ),
          ),
        ],
      ),

      // ── PeoniaFilterChip ──────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaFilterChip',
        useCases: [
          WidgetbookUseCase(
            name: 'Unselected',
            builder: (context) => Center(
              child: PeoniaFilterChip(
                label: 'Todas',
                selected: false,
                onSelected: (_) {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Selected',
            builder: (context) => Center(
              child: PeoniaFilterChip(
                label: 'Activas',
                selected: true,
                onSelected: (_) {},
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaCard ────────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaCard',
        useCases: [
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Contenido de la tarjeta', style: PeoniaTypography.body),
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Tappable',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaCard(
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Pulsa para abrir', style: PeoniaTypography.body),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaTextField ───────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaTextField',
        useCases: [
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaTextField(hint: 'Escribe algo...'),
            ),
          ),
          WidgetbookUseCase(
            name: 'With label',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaTextField(
                label: 'Nombre de la planta',
                hint: 'Ej. Monstera',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With error',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaTextField(
                label: 'Email',
                hint: 'tu@email.com',
                errorText: 'Email inválido',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Disabled',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaTextField(
                label: 'ID dispositivo',
                hint: 'Auto-generado',
                enabled: false,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With prefix icon',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaTextField(
                label: 'Buscar',
                hint: 'Nombre o tipo',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaLoader ──────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaLoader',
        useCases: [
          WidgetbookUseCase(
            name: 'Small',
            builder: (context) => const Center(
              child: PeoniaLoader(size: PeoniaLoaderSize.small),
            ),
          ),
          WidgetbookUseCase(
            name: 'Medium',
            builder: (context) => const Center(child: PeoniaLoader()),
          ),
          WidgetbookUseCase(
            name: 'Large',
            builder: (context) => const Center(
              child: PeoniaLoader(size: PeoniaLoaderSize.large),
            ),
          ),
        ],
      ),

      // ── PeoniaProgressBar ─────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaProgressBar',
        useCases: [
          WidgetbookUseCase(
            name: 'Success',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: const PeoniaProgressBar(value: 0.75),
            ),
          ),
          WidgetbookUseCase(
            name: 'Warning',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaProgressBar(
                value: 0.4,
                tone: PeoniaBadgeTone.warning,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Error',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaProgressBar(
                value: 0.15,
                tone: PeoniaBadgeTone.error,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Info',
            builder: (context) => const Padding(
              padding: EdgeInsets.all(24),
              child: PeoniaProgressBar(
                value: 0.6,
                tone: PeoniaBadgeTone.info,
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaLogo ────────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaLogo',
        useCases: [
          WidgetbookUseCase(
            name: 'Horizontal (mark + wordmark)',
            builder: (context) => const Center(child: PeoniaLogo()),
          ),
          WidgetbookUseCase(
            name: 'Mark only',
            builder: (context) => const Center(
              child: PeoniaLogo(variant: PeoniaLogoVariant.mark, size: 64),
            ),
          ),
        ],
      ),

      // ── PeoniaIconButton ──────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaIconButton',
        useCases: [
          WidgetbookUseCase(
            name: 'Ghost',
            builder: (context) => Center(
              child: PeoniaIconButton(
                icon: Icons.notifications_outlined,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Filled',
            builder: (context) => Center(
              child: PeoniaIconButton(
                icon: Icons.add,
                style: PeoniaIconButtonStyle.filled,
                onPressed: () {},
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Outlined',
            builder: (context) => Center(
              child: PeoniaIconButton(
                icon: Icons.settings_outlined,
                style: PeoniaIconButtonStyle.outlined,
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaSectionHeader ───────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaSectionHeader',
        useCases: [
          WidgetbookUseCase(
            name: 'Without action',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaSectionHeader(
                icon: Icons.water_drop_outlined,
                title: 'Historial de riego',
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'With trailing action',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: PeoniaSectionHeader(
                icon: Icons.notifications_outlined,
                title: 'Alertas recientes',
                trailing: Text(
                  'Ver todo',
                  style: PeoniaTypography.label.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaSwitch ──────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaSwitch',
        useCases: [
          WidgetbookUseCase(
            name: 'Off',
            builder: (context) => Center(
              child: PeoniaSwitch(value: false, onChanged: (_) {}),
            ),
          ),
          WidgetbookUseCase(
            name: 'On',
            builder: (context) => Center(
              child: PeoniaSwitch(value: true, onChanged: (_) {}),
            ),
          ),
        ],
      ),

      // ── PeoniaShimmer ─────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaShimmer',
        useCases: [
          WidgetbookUseCase(
            name: 'Text line',
            builder: (context) => const Center(
              child: PeoniaShimmer(width: 200, height: 16),
            ),
          ),
          WidgetbookUseCase(
            name: 'Avatar',
            builder: (context) => const Center(
              child: PeoniaShimmer(width: 48, height: 48, radius: 24),
            ),
          ),
          WidgetbookUseCase(
            name: 'Card skeleton',
            builder: (context) => Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  PeoniaShimmer(width: 240, height: 20),
                  SizedBox(height: 8),
                  PeoniaShimmer(width: 160, height: 14),
                  SizedBox(height: 12),
                  PeoniaShimmer(width: double.infinity, height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaToast ───────────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaToast',
        useCases: [
          WidgetbookUseCase(
            name: 'Show toast',
            builder: (context) => Center(
              child: PeoniaButton(
                label: 'Mostrar toast',
                icon: Icons.notifications,
                onPressed: () => PeoniaToast.show(
                  context,
                  message: 'Riego completado con éxito',
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaCircleAvatar ────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaCircleAvatar',
        useCases: [
          WidgetbookUseCase(
            name: 'Initials',
            builder: (context) => const Center(
              child: PeoniaCircleAvatar(initials: 'JP'),
            ),
          ),
          WidgetbookUseCase(
            name: 'Large with border',
            builder: (context) => Center(
              child: PeoniaCircleAvatar(
                radius: 36,
                initials: 'MA',
                borderColor: PeoniaColors.green500,
                borderWidth: 2,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Small',
            builder: (context) => const Center(
              child: PeoniaCircleAvatar(radius: 16, initials: 'X'),
            ),
          ),
        ],
      ),

      // ── PeoniaHealthRing ──────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaHealthRing',
        useCases: [
          WidgetbookUseCase(
            name: 'High (success)',
            builder: (context) => Center(
              child: PeoniaHealthRing(
                value: 0.85,
                child: Text(
                  '85%',
                  style: PeoniaTypography.titleSmall,
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Medium (warning)',
            builder: (context) => Center(
              child: PeoniaHealthRing(
                value: 0.5,
                tone: PeoniaBadgeTone.warning,
                child: Text(
                  '50%',
                  style: PeoniaTypography.titleSmall,
                ),
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Low (error)',
            builder: (context) => Center(
              child: PeoniaHealthRing(
                value: 0.2,
                tone: PeoniaBadgeTone.error,
                child: Text(
                  '20%',
                  style: PeoniaTypography.titleSmall,
                ),
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaGradientText ────────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaGradientText',
        useCases: [
          WidgetbookUseCase(
            name: 'Water gradient',
            builder: (context) => Center(
              child: PeoniaGradientText(
                text: 'peonIA',
                gradient: PeoniaGradients.water,
                style: PeoniaTypography.headline,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Plant gradient',
            builder: (context) => Center(
              child: PeoniaGradientText(
                text: 'peonIA',
                gradient: PeoniaGradients.plant,
                style: PeoniaTypography.headline,
              ),
            ),
          ),
          WidgetbookUseCase(
            name: 'Peony gradient',
            builder: (context) => Center(
              child: PeoniaGradientText(
                text: 'peonIA',
                gradient: PeoniaGradients.peony,
                style: PeoniaTypography.headline,
              ),
            ),
          ),
        ],
      ),

      // ── PeoniaAnimatedTapScale ────────────────────────────────────────────
      WidgetbookComponent(
        name: 'PeoniaAnimatedTapScale',
        useCases: [
          WidgetbookUseCase(
            name: 'Wrapping a card',
            builder: (context) => Center(
              child: PeoniaAnimatedTapScale(
                onTap: () {},
                child: PeoniaCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text('Pulsa para escalar', style: PeoniaTypography.body),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
