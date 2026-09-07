# Design: sistema de diseño neumórfico intercambiable en una línea

## Contexto

Jorge quiere acercar la app PeonIA a una dirección visual concreta: **neumorfismo** (paneles extruidos, sombra dual suave) como base, con **toques skeuomórficos** en los widgets que muestran lecturas de sensor directas (temperatura, humedad, luz — tratamiento tipo display LCD), todo **gobernado por minimalismo**. Memoria de referencia: `/home/george/.claude/projects/-mnt-nvme-Repos-PeonIA/memory/peonia-design-system.md` (incluye imagen de referencia `peonia-ui-mock.jpg`).

Se prototipó en HTML sobre dos pantallas del workspace de migración (`peonia_flutter/migration/screens/{01-dashboard,03-plant-detail}/ui-design-neumorphic.html`), iterado una vez con feedback de Jorge (anchos, pesos de fuente, botones más 3D), y **aprobado al 90%** ("me gusta mucho, hay margen pero está mucho mejor que antes"). Esos dos ficheros HTML son la referencia pixel-level de estilo para este trabajo — no inventar valores nuevos, extraerlos de ahí.

Jorge pidió explícitamente: preparar **todo** el design system con este estilo, estructurado como un **design system nuevo e intercambiable**, de forma que `peonia_flutter` solo cambie **una línea** para pasar de un estilo a otro — igual que el patrón ya usado en Wedded (`wedded_flutter`/`wedded_design_system`, sistema `VRB` vs `WeddedDesignSystem` legacy).

## Investigación previa (grounding)

**`peonia_design_system`** (repo separado, `/mnt/nvme/Repos/PeonIA/peonia_design_system`):
- `tokens/primitives/*.json` (DTCG/W3C) → Style Dictionary (`build/sd.config.mjs`, formatter custom `build/formatters/dart.mjs`) → Dart en `peonia/flutter/lib/src/generated/tokens/` (aunque hoy el output real vive en `peonia/flutter/lib/src/tokens/` — hay drift entre el `buildPath` del config y el estado real en disco; verificar con `npm run build` + `git status` antes de tocar).
- Categorías de tokens: `color`, `spacing`, `radius`, `shadow`, `motion`, `textStyle` (typography), `gradient`/`themedGradient`.
- Existe un flag `--brand=` en `build/sd.config.mjs:54` **ya presente pero sin cablear** — no cambia `buildPath` ni filtra tokens, solo se imprime en el log. Es el seam natural para esta feature.
- Paquete Dart: `system_design_peonia` (`peonia/flutter/pubspec.yaml`, versión `0.1.0`, no publicado). README del repo raíz ya anticipa una tabla plural de "Design Systems" (hoy solo `peonia`, `Active`).
- Barrel único: `peonia/flutter/lib/system_design_peonia.dart` — exporta 7 clases de tokens + `PeoniaIconSet` + **17 atoms + 16 molecules + 1 organism** (lista completa más abajo).

**`peonia_flutter`** (consumidor):
- Dependencia por path: `pubspec.yaml:75-77` → `path: ../peonia_design_system/peonia/flutter`.
- Abstracción ya existente `AppDesignSystem` (`lib/core/design_system/app_design_system.dart`), **una sola implementación** hoy: `PeoniaDesignSystem` (`lib/core/design_system/peonia_design_system.dart`), registrada vía GetIt en `lib/core/services/injection.dart:74`.
- **Gap real**: `lib/app.dart:25-27` NO pasa por `sl<AppDesignSystem>()` — llama a `PeoniaTheme.light()/.dark()` (`lib/core/theme/peonia_theme_adapter.dart`) directamente. Esto rompe la promesa de "una línea" tal y como está hoy: cambiar la implementación en `injection.dart` no cambiaría nada en pantalla porque `app.dart` bypasea la abstracción.
- Contrato semántico adicional: `PeoniaTokens extends ThemeExtension<PeoniaTokens>` (`lib/core/design/peonia_tokens.dart`), implementado por `PeoniaTokensImpl`, registrado en `ThemeData.extensions`, resuelto vía `context.tokens`.

**Patrón de referencia en Wedded** (`wedded_flutter`/`wedded_design_system`):
- Dos implementaciones de `AppDesignSystem`: `VRBDesignSystem` (paquete externo `system_design_vrb`, git dependency pineada a tag) y `WeddedDesignSystem` (legacy, 100% in-app, sin dependencia externa).
- **La línea real**: `wedded_flutter/lib/core/services/injection.dart:723-725` — `sl.registerSingleton<AppDesignSystem>(const VRBDesignSystem());`, comentada explícitamente como el punto de swap.
- `wedded_flutter/lib/app.dart:391-399` consume siempre `sl<AppDesignSystem>().theme` / `.darkTheme` — nunca bypasea la abstracción. Esto es lo que hace que el swap funcione de verdad, y es exactamente lo que falta en PeonIA hoy.
- Segunda línea de fallback en `design_system_provider.dart` (`?? const VRBDesignSystem()`) que debe mantenerse sincronizada — se replica el mismo cuidado en PeonIA.

## Decisión de arquitectura

**Dónde vive el nuevo estilo: nuevo "sistema" hermano dentro del mismo repo `peonia_design_system`.**

Se descarta un repo nuevo separado (duplicaría CI/build/Widgetbook sin beneficio — PeonIA ya tiene esta infraestructura lista para reutilizar). Se aprovecha que el propio README del repo ya anticipa una tabla plural de sistemas, y que el flag `--brand=` ya está ahí esperando cablearse.

Estructura nueva, espejo de la existente:

```
peonia_design_system/
  tokens/
    peonia/primitives/*.json          ← MOVIDO desde tokens/primitives/ (mismo contenido, mismo output generado)
    peonia-neumorphic/primitives/*.json  ← NUEVO
  peonia/flutter/                     ← sin cambios de comportamiento (solo mueve su fuente de tokens)
  peonia-neumorphic/
    flutter/                          ← NUEVO, paquete `system_design_peonia_neumorphic`
    widgetbook/                       ← NUEVO, réplica de la infra existente
```

`build/sd.config.mjs` se modifica para que `--brand=peonia|peonia-neumorphic` (con default `peonia` para no romper `npm run build` sin argumentos) seleccione `tokens/<brand>/primitives/` como fuente y `<brand>/flutter/lib/src/generated/tokens/` como destino.

**Riesgo a confirmar antes de tocar nada**: mover `tokens/primitives/` → `tokens/peonia/primitives/` es un cambio estructural del repo existente, aunque el output Dart generado debe ser byte-idéntico (mismo contenido, solo cambia la ruta de origen). Verificar con un diff del build antes/después de mover, no asumir.

## Tokens del sistema neumórfico

Extraídos literalmente de los dos prototipos HTML aprobados (`ui-design-neumorphic.html` en `plant-detail` y `dashboard`), no inventados:

**Color**: se **reutilizan las mismas escalas** que `peonia` (verde/azul/naranja/rojo/neutral) — el prototipo aprobado no cambió paleta, solo cómo se aplica. `tokens/peonia-neumorphic/primitives/color.json` puede referenciar (`{color.xxx}`) los primitivos de `peonia` en vez de duplicarlos, si el pipeline de Style Dictionary lo permite entre brands; si no, se copian literalmente (decidir en implementación, ambas opciones son correctas siempre que los valores no diverjan).

**Shadow — nuevo, es el corazón del cambio**:
- Neumórfico extruido (base de tarjetas/paneles): `8px 8px 16px var(--neu-dark), -8px -8px 16px var(--neu-light)` con `--neu-dark: rgba(163,173,184,.45)`, `--neu-light: rgba(255,255,255,.9)` — derivados del propio `scaffold` (`#EFF1F3`), no introducen color nuevo.
- Neumórfico hundido/inset (tracks, barras de progreso): `inset 3px 3px 6px var(--neu-dark), inset -3px -3px 6px var(--neu-light)`.
- Botón primario (más 3D, feedback de Jorge): `6px 6px 14px var(--neu-dark), -4px -4px 10px rgba(255,255,255,.6), inset 0 1px 0 rgba(255,255,255,.4), inset 0 -3px 6px rgba(0,0,0,.18)`.
- Display LCD (skeuomórfico, solo lecturas de sensor): `inset 3px 3px 6px rgba(140,150,160,.4), inset -3px -3px 6px rgba(255,255,255,.7)` (verificar valor exacto del segundo inset en el HTML al implementar) sobre fondo `--lcd-bg: #D9DEE0`.

**Radius**: `20px` en tarjetas (`peonia` usa `12px`/`lg` — el neumorfismo pide curvas más generosas para que la sombra dual se lea bien), `14px` en botones/tiles, `10px` en tracks, `999px` en pills/toggles (igual que `peonia`).

**Typography**:
- Base: se mantiene `Quicksand` (mismo token family que `peonia`), pero **pesos más suaves** — regla global de negrita bajada de `bold`(700 por defecto del navegador)/`600`+ a `600` salvo headline principal (`700` explícito, reservado a título de pantalla). Métrica/badge bajados a `500`/`600`.
- **Nueva familia solo para displays LCD**: `VT323` (monospace, estilo 7 segmentos), `28px`, `letter-spacing:1px`, `text-shadow: 0 0 4px var(--lcd-glow)` con `--lcd-glow: rgba(16,98,37,.25)` — token nuevo `textStyle.lcdDisplay`, sin equivalente en `peonia`.

**Motion**: heredar de `peonia` sin cambios — el prototipo no tocó duraciones/curvas.

## Componentes — alcance completo (34)

El swap es global (una línea = toda la app), así que los 34 componentes del barrel actual necesitan versión neumórfica. Lista exacta (de `peonia/flutter/lib/system_design_peonia.dart`):

**Atoms (17)**: `PeoniaAnimatedTapScale`, `PeoniaBadge`, `PeoniaButton`, `PeoniaCard`, `PeoniaChip`, `PeoniaCircleAvatar`, `PeoniaGradientText`, `PeoniaHealthRing`, `PeoniaIconButton`, `PeoniaLoader`, `PeoniaLogo`, `PeoniaProgressBar`, `PeoniaSectionHeader`, `PeoniaShimmer`, `PeoniaSwitch`, `PeoniaTextField`, `PeoniaToast`.

**Molecules (16)**: `PeoniaAlertDialog`, `PeoniaBottomNav`, `PeoniaEmptyState`, `PeoniaErrorState`, `PeoniaExpandableDescription`, `PeoniaFilterChipGroup`, `PeoniaImageOverlay`, `PeoniaInfoRow`, `PeoniaListTile`, `PeoniaModalBottomSheet`, `PeoniaProfileAvatar`, `PeoniaScaffold`, `PeoniaStatTile`, `PeoniaStepProgressIndicator`, `PeoniaSwitchRow`, `PeoniaTipChip`.

**Organisms (1)**: `PeoniaSplash`.

**Criterio de aplicación** (derivado directamente del feedback de Jorge sobre el prototipo, no inventar reglas nuevas):
- `PeoniaCard` y cualquier contenedor tipo panel → sombra dual extruida.
- `PeoniaButton` (variante primaria), `PeoniaSwitch`, cualquier control "pulsable" → tratamiento 3D reforzado (extruido + inset highlight/sombra, como el botón "Regar ahora" y el toggle del prototipo).
- `PeoniaProgressBar` y cualquier track → hundido (inset), sin tipografía LCD (es una barra, no un texto de lectura).
- `PeoniaStatTile` **cuando representa una lectura de sensor directa** (temperatura/humedad/luz/nivel) → tratamiento LCD completo (fondo hundido + `VT323` + glow). Cuando representa una métrica calculada/predicción (ej. anillo de salud, próximo riego) → neumórfico normal, **sin** LCD — así se hizo en el prototipo con el anillo de 78%.
- Resto de componentes (badges, chips, avatares, empty/error states, etc.) → neumorfismo base sin skeuomorfismo, sombras/radios suavizados, sin criterio especial más allá de los tokens nuevos.

Un componente sin análogo claro en los dos prototipos aprobados no tiene referencia pixel-level — aplicar el mismo criterio (neumórfico base + minimalismo) por analogía y flaggear para revisión visual en el Widgetbook, no inventar un tratamiento nuevo no pedido.

## Adenda — hallazgo crítico de alcance (post-aprobación)

Verificación de código (no asumida): `lib/core/design/design.dart` hace `export 'package:system_design_peonia/system_design_peonia.dart';` y lo importan **50 ficheros** de `peonia_flutter/lib`. Un `export` de Dart se resuelve en compilación, no en runtime — así que cualquier pantalla que construya `PeoniaStatTile(...)`, `PeoniaChip(...)`, etc. directamente queda **hardwired** al paquete actual, sin importar qué implementación de `AppDesignSystem` esté registrada en el DI.

`AppDesignSystem` hoy solo expone **7** métodos factory (`card`, `button`, `iconButton`, `badge`, `loader`, `bottomNav`, `showToast`/`showConfirmDialog`) de los 34/35 widgets del catálogo. El resto —incluido `PeoniaStatTile`, donde vive el tratamiento LCD aprobado— no pasa por esa abstracción.

**Decisión de Jorge: migración completa.** Para que "una línea cambia todo" sea cierto de verdad:
1. `AppDesignSystem` se amplía a un método factory por cada uno de los 34/35 widgets (mismo patrón que los 7 existentes).
2. `PeoniaDesignSystem` implementa los 27 métodos nuevos delegando a los widgets `Peonia*` actuales (sin cambio visual, solo expone lo que ya existía).
3. `PeoniaNeumorphicDesignSystem` implementa los 34 delegando a los widgets nuevos del paquete neumórfico.
4. Los ~50 ficheros que hoy construyen `Peonia*` directamente se migran a `context.ds.*`. `design.dart` deja de reexportar `system_design_peonia` en bruto (o se restringe a lo que de verdad necesite seguir siendo estático — tokens/tipos, no construcción de widgets).

Esto es exactamente el trabajo que Wedded ya completó (PRs #380-#387, migración documentada, no trivial) — no es una idea nueva, es aplicar el mismo patrón probado.

## Integración en `peonia_flutter`

1. **Arreglar `lib/app.dart:25-27`**: sustituir la llamada directa a `PeoniaTheme.light()/.dark()` por `sl<AppDesignSystem>().theme` / `.darkTheme`, igual que Wedded. Esto es un fix necesario incluso si nunca se activara el sistema neumórfico — hoy la abstracción `AppDesignSystem` no gobierna el tema real de la app.
2. **Nuevo adaptador** `PeoniaNeumorphicTheme` (`lib/core/theme/`, espejo de `peonia_theme_adapter.dart`) construyendo `ThemeData` desde los tokens del paquete `system_design_peonia_neumorphic`.
3. **Nueva implementación** `PeoniaNeumorphicDesignSystem implements AppDesignSystem` (`lib/core/design_system/`), delegando a `PeoniaNeumorphicTheme` y a los 34 widgets neumórficos.
4. **`pubspec.yaml`**: añadir `system_design_peonia_neumorphic` como segunda path dependency (`path: ../peonia_design_system/peonia-neumorphic/flutter`), sin quitar la existente.
5. **La línea**: en `lib/core/services/injection.dart:74`, `PeoniaNeumorphicDesignSystem()` queda registrado como **default activo** (rol de `VRBDesignSystem` en Wedded), `PeoniaDesignSystem()` es el fallback/rollback (rol de `WeddedDesignSystem`). Cambiar de uno a otro en el futuro es esa única línea. Comentario inline explícito, como en Wedded.
6. Si existe un fallback hardcodeado equivalente al `design_system_provider.dart` de Wedded en PeonIA, sincronizarlo con la misma línea (verificar en implementación si PeonIA tiene ese fallback o no).

## Fuera de alcance

- Publicar `system_design_peonia_neumorphic` como git dependency pineada a tag (Wedded lo hace, PeonIA hoy usa path dependency para todo, pre-1.0, no publicado) — mantener consistencia con la práctica actual del repo, no introducir rigor de versionado que el resto del proyecto no tiene todavía.
- Migrar el registro de datos/lógica de negocio — esto es puramente visual/tokens/widgets.
- Refinar más allá del 90% aprobado sin feedback adicional de Jorge sobre los prototipos HTML — el criterio de aplicación a los 34 componentes se deriva de lo ya validado, no se inventan nuevos ajustes de estilo no pedidos.
- Tocar `peonia_system_design` (el repo legacy paralelo mencionado en `CONSUMING.md`, no explorado, fuera de alcance de esta feature).

## Verificación

- **Build de tokens**: `npm run build -- --brand=peonia` y `--brand=peonia-neumorphic` generan Dart sin errores; diff del output de `--brand=peonia` antes/después del refactor de carpetas debe ser vacío (confirma que mover `tokens/primitives/` no cambió nada generado).
- **Widgetbook**: los 34 componentes neumórficos renderizan en `peonia-neumorphic/widgetbook/` sin excepciones.
- **Flutter**: `flutter analyze` limpio en `peonia_flutter` tras añadir la segunda dependencia y arreglar `app.dart`.
- **Visual end-to-end**: con la línea de `injection.dart` apuntando a `PeoniaNeumorphicDesignSystem`, lanzar la app en el emulador (jardín virtual, `wrun garden up`) y navegar Dashboard + Plant Detail — deben verse equivalentes a los dos HTML aprobados. Volver a cambiar la línea a `PeoniaDesignSystem` y confirmar que la app vuelve exactamente al estilo actual (regresión cero en el sistema legacy).
