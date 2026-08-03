import 'package:flutter/material.dart';
import 'peonia_colors.dart';

/// Gradient tokens for the Peonia design system.
///
/// Static const gradients do not require a [BuildContext] and use
/// [PeoniaColors] constants directly.  Theme-aware gradients accept a
/// [Brightness] parameter so callers can pass
/// `Theme.of(context).brightness`.
class PeoniaGradients {
  PeoniaGradients._();

  // ── Static const gradients ────────────────────────────────────────────────

  /// Soft blue gradient, used for water / irrigation-related surfaces.
  static const LinearGradient water = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [PeoniaColors.blue50, PeoniaColors.blue100],
  );

  /// Soft green gradient, used for plant / nature-related surfaces.
  static const LinearGradient plant = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [PeoniaColors.green50, PeoniaColors.green100],
  );

  /// Peony (brand rose) gradient, used for accent / logo surfaces.
  static const LinearGradient peony = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [PeoniaColors.peony300, PeoniaColors.peony500],
  );

  /// Bottom-protection overlay: transparent → 70 % black.
  /// Designed for image overlays where a bottom legend needs legibility.
  static const LinearGradient overlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0xB3000000)],
  );

  /// Top-protection overlay: 50 % black → transparent.
  /// Designed for top-bar / status-bar protection on full-bleed images.
  static const LinearGradient overlayTop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x80000000), Color(0x00000000)],
  );

  // ── Theme-aware gradients ─────────────────────────────────────────────────

  /// Background gradient that matches the scaffold surface for the given
  /// [brightness].
  static LinearGradient scaffold(Brightness brightness) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: brightness == Brightness.dark
            ? [PeoniaColors.scaffoldDark, PeoniaColors.neutral900]
            : [PeoniaColors.scaffoldLight, PeoniaColors.neutral100],
      );

  /// Brand-green accent gradient, diagonal, for CTAs and highlighted cards.
  static LinearGradient accent(Brightness brightness) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: brightness == Brightness.dark
            ? [PeoniaColors.green400, PeoniaColors.green600]
            : [PeoniaColors.green500, PeoniaColors.green700],
      );
}
