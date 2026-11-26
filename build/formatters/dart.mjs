/**
 * Custom Style Dictionary formatter for Dart (Flutter).
 *
 * Adapted from wedded_design_system/build/formatters/dart.mjs (Dart only,
 * no TS/CSS variants), extended with Peonia-specific composite types:
 *
 * Type mapping:
 *   color         → Color(0xAARRGGBB)      – requires flutter/material.dart import
 *   dimension     → double                 – strips "px", returns num
 *   duration      → Duration(milliseconds: N)
 *   shadow        → List<BoxShadow>        – requires flutter/material.dart import
 *   curve         → Curve (Curves.*)       – requires flutter/animation.dart import
 *   textStyle     → TextStyle getter via GoogleFonts.quicksand
 *                                      – requires flutter/widgets.dart + google_fonts
 *   gradient      → const LinearGradient   – requires flutter/material.dart import
 *   themedGradient→ LinearGradient method taking a Brightness
 *                                      – requires flutter/material.dart import
 *
 * Custom (non-DTCG) types — curve, textStyle, gradient, themedGradient — carry
 * Flutter-specific composites that the DTCG spec cannot express. Their $value
 * payloads are defined in tokens/primitives/*.json.
 */

/**
 * Parse a DTCG hex color (with or without alpha prefix) into 0xAARRGGBB.
 *
 * Supported input formats:
 *   "#RRGGBB"     → 0xFF + RRGGBB
 *   "#AARRGGBB"   → 0x + AARRGGBB   (DTCG shadow color format)
 */
function hexToFlutterColor(hex) {
  const h = hex.replace('#', '');
  if (h.length === 6) {
    return `Color(0xFF${h.toUpperCase()})`;
  } else if (h.length === 8) {
    return `Color(0x${h.toUpperCase()})`;
  }
  throw new Error(`Unsupported hex color format: ${hex}`);
}

/**
 * Parse a CSS rgba(...) color string into a Dart Color.fromRGBO() expression.
 * Accepts: "rgba(R, G, B, A)" where A is 0.0–1.0
 */
function rgbaToFlutterColor(rgba) {
  const m = rgba.match(/rgba\(\s*(\d+)\s*,\s*(\d+)\s*,\s*([\d.]+)\s*,\s*([\d.]+)\s*\)/);
  if (!m) throw new Error(`Cannot parse rgba color: ${rgba}`);
  const [, r, g, b, a] = m;
  return `Color.fromRGBO(${r}, ${g}, ${b}, ${a})`;
}

/**
 * Dispatch color value: hex or rgba.
 */
function colorToFlutterColor(value) {
  const v = String(value).trim();
  if (v.startsWith('#')) return hexToFlutterColor(v);
  if (v.startsWith('rgba(')) return rgbaToFlutterColor(v);
  throw new Error(`Unsupported color format: ${value}`);
}

/**
 * A gradient stop color: when the token source references another color token
 * (`{color.green500}`), emit a reference to the generated colors class
 * (`PeoniaColors.green500`) so the generated file stays semantic. Literal
 * values are emitted as Color(...) expressions.
 */
function gradientColorToDart(resolved, original, colorClass) {
  const m = /^\{color\.([A-Za-z0-9_]+)\}$/.exec(String(original ?? '').trim());
  if (m && colorClass) return `${colorClass}.${m[1]}`;
  return colorToFlutterColor(resolved);
}

/**
 * Parse a DTCG dimension string like "4px" → 4.0
 */
function parseDimension(value) {
  const num = parseFloat(String(value).replace('px', ''));
  if (isNaN(num)) throw new Error(`Cannot parse dimension: ${value}`);
  return Number.isInteger(num) ? `${num}.0` : `${num}`;
}

/**
 * Parse a DTCG duration string like "200ms" → Duration(milliseconds: 200)
 */
function parseDuration(value) {
  const ms = parseInt(String(value).replace('ms', ''), 10);
  if (isNaN(ms)) throw new Error(`Cannot parse duration: ${value}`);
  return `Duration(milliseconds: ${ms})`;
}

/**
 * Parse a DTCG shadow value object → Dart BoxShadow expression.
 * shadow.$value = { color, offsetX, offsetY, blur, spread }
 */
function parseShadow(shadowValue) {
  // Multi-layer shadow: DTCG allows an array of shadow objects.
  if (Array.isArray(shadowValue)) {
    return shadowValue.map(parseShadowLayer).join(', ');
  }
  return parseShadowLayer(shadowValue);
}

function parseShadowLayer(shadowValue) {
  const color = colorToFlutterColor(shadowValue.color);
  const offsetX = parseFloat(String(shadowValue.offsetX).replace('px', ''));
  const offsetY = parseFloat(String(shadowValue.offsetY).replace('px', ''));
  const blur = parseFloat(String(shadowValue.blur).replace('px', ''));
  const spread = parseFloat(String(shadowValue.spread ?? '0px').replace('px', ''));

  const offsetStr = (offsetX === 0 && offsetY === 0)
    ? 'offset: Offset.zero'
    : `offset: Offset(${offsetX}, ${offsetY})`;

  const parts = [
    offsetStr,
    `blurRadius: ${blur}`,
  ];
  if (spread !== 0) {
    parts.push(`spreadRadius: ${spread}`);
  }
  parts.push(`color: ${color}`);

  return `BoxShadow(${parts.join(', ')})`;
}

/**
 * Emit a static TextStyle getter backed by GoogleFonts.quicksand.
 * textStyle.$value = { fontSize: <number>, fontWeight: <100..900> }
 */
function emitTextStyleGetter(lines, name, value, indent) {
  const fontSize = Number(value.fontSize);
  const fontWeight = Number(value.fontWeight);
  if (isNaN(fontSize)) throw new Error(`Cannot parse textStyle fontSize: ${value.fontSize}`);
  if (isNaN(fontWeight)) throw new Error(`Cannot parse textStyle fontWeight: ${value.fontWeight}`);

  lines.push(`${indent}static TextStyle get ${name} => GoogleFonts.quicksand(`);
  lines.push(`${indent}      fontSize: ${fontSize},`);
  lines.push(`${indent}      fontWeight: FontWeight.w${fontWeight},`);
  lines.push(`${indent}    );`);
}

/**
 * Emit a static const LinearGradient field.
 * gradient.$value = { begin, end, colors: [...] }
 */
function emitGradientField(lines, name, value, originalValue, colorClass, indent) {
  const colors = value.colors.map((c, i) =>
    gradientColorToDart(c, originalValue?.colors?.[i], colorClass)
  ).join(', ');

  lines.push(`${indent}static const LinearGradient ${name} = LinearGradient(`);
  lines.push(`${indent}  begin: Alignment.${value.begin},`);
  lines.push(`${indent}  end: Alignment.${value.end},`);
  lines.push(`${indent}  colors: [${colors}],`);
  lines.push(`${indent});`);
}

/**
 * Emit a theme-aware LinearGradient method taking a Brightness.
 * themedGradient.$value = { begin, end, light: [...], dark: [...] }
 */
function emitThemedGradientMethod(lines, name, value, originalValue, colorClass, indent) {
  const dark = value.dark.map((c, i) =>
    gradientColorToDart(c, originalValue?.dark?.[i], colorClass)
  ).join(', ');
  const light = value.light.map((c, i) =>
    gradientColorToDart(c, originalValue?.light?.[i], colorClass)
  ).join(', ');

  lines.push(`${indent}static LinearGradient ${name}(Brightness brightness) => LinearGradient(`);
  lines.push(`${indent}      begin: Alignment.${value.begin},`);
  lines.push(`${indent}      end: Alignment.${value.end},`);
  lines.push(`${indent}      colors: brightness == Brightness.dark`);
  lines.push(`${indent}          ? [${dark}]`);
  lines.push(`${indent}          : [${light}],`);
  lines.push(`${indent}    );`);
}

/**
 * Generate a Dart token value string from a Style Dictionary token.
 */
function tokenToDartValue(token) {
  const type = token.$type ?? token.type;
  const value = token.$value ?? token.value;

  switch (type) {
    case 'color':
      return colorToFlutterColor(value);
    case 'dimension':
      return parseDimension(value);
    case 'duration':
      return parseDuration(value);
    case 'number': {
      // Plain numeric value (e.g. opacity 0–1). Emit as a Dart double.
      const n = Number(value);
      if (isNaN(n)) throw new Error(`Cannot parse number: ${value}`);
      return Number.isInteger(n) ? `${n}.0` : `${n}`;
    }
    case 'shadow':
      return parseShadow(value);
    case 'curve':
      // Flutter curve constant, e.g. "Curves.easeOut" — emitted as-is.
      return String(value);
    default:
      throw new Error(`Unsupported token type for Dart: ${type} (token: ${token.name})`);
  }
}

/**
 * Determine the Dart type annotation from a DTCG type.
 */
function dartTypeAnnotation(token) {
  const type = token.$type ?? token.type;
  switch (type) {
    case 'color':     return 'Color';
    case 'dimension': return 'double';
    case 'duration':  return 'Duration';
    case 'number':    return 'double';
    case 'shadow':    return 'BoxShadow';
    case 'curve':     return 'Curve';
    default:          return 'dynamic';
  }
}

/**
 * Main formatter function.
 *
 * options.className          — the Dart class name (e.g. 'PeoniaColors')
 * options.privateConstructor — if true, emit `class X { X._();` instead of
 *                              `abstract final class X {` (for classes that
 *                              also expose static methods, e.g. PeoniaGradients)
 * options.colorClass         — generated colors class name used when a
 *                              gradient references a color token
 */
export function dartFormatter({ dictionary, options }) {
  const className = options?.className ?? 'Tokens';
  const colorClass = options?.colorClass ?? null;
  const tokens = dictionary.allTokens;

  if (tokens.length === 0) {
    return `// GENERATED BY STYLE DICTIONARY — DO NOT EDIT\n// Source: tokens/ directory\n\n// No tokens in this group.\n`;
  }

  const types = new Set(tokens.map(t => t.$type ?? t.type));

  const needsMaterial = ['color', 'shadow', 'gradient', 'themedGradient'].some(t => types.has(t));
  const needsAnimation = !needsMaterial && types.has('curve');
  const needsTextStyle = types.has('textStyle');

  const lines = [
    '// GENERATED BY STYLE DICTIONARY — DO NOT EDIT',
    '// Source: tokens/ directory',
    '',
  ];

  if (needsMaterial) {
    lines.push("import 'package:flutter/material.dart';");
  } else if (needsAnimation) {
    lines.push("import 'package:flutter/animation.dart';");
  }
  if (needsTextStyle) {
    lines.push("import 'package:flutter/widgets.dart';");
    lines.push("import 'package:google_fonts/google_fonts.dart';");
  }
  // Gradient files referencing color tokens need the generated colors class.
  if ((types.has('gradient') || types.has('themedGradient')) && colorClass) {
    lines.push("import 'peonia_colors.dart';");
  }
  if (needsMaterial || needsAnimation || needsTextStyle ||
      ((types.has('gradient') || types.has('themedGradient')) && colorClass)) {
    lines.push('');
  }

  if (options?.privateConstructor) {
    lines.push(`class ${className} {`);
    lines.push(`  ${className}._();`);
    lines.push('');
  } else {
    lines.push(`abstract final class ${className} {`);
  }

  for (const token of tokens) {
    // The token name is the last path segment (dot-separated)
    const name = token.path.at(-1);
    const type = token.$type ?? token.type;
    const value = token.$value ?? token.value;
    const originalValue = token.original?.$value ?? token.original?.value;

    try {
      switch (type) {
        case 'textStyle':
          emitTextStyleGetter(lines, name, value, '  ');
          break;
        case 'gradient':
          emitGradientField(lines, name, value, originalValue, colorClass, '  ');
          break;
        case 'themedGradient':
          emitThemedGradientMethod(lines, name, value, originalValue, colorClass, '  ');
          break;
        case 'shadow': {
          const valueStr = tokenToDartValue(token);
          if (Array.isArray(value) && value.length === 0) {
            lines.push(`  static const List<BoxShadow> ${name} = [];`);
          } else {
            lines.push(`  static const List<BoxShadow> ${name} = [`);
            lines.push(`    ${valueStr},`);
            lines.push(`  ];`);
          }
          break;
        }
        default: {
          const valueStr = tokenToDartValue(token);
          lines.push(`  static const ${dartTypeAnnotation(token)} ${name} = ${valueStr};`);
        }
      }
    } catch (err) {
      throw new Error(`Invalid token ${token.path.join('.')}: ${err.message}`, { cause: err });
    }
  }

  lines.push('}');
  lines.push('');

  return lines.join('\n');
}
