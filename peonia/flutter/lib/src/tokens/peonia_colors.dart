import 'package:flutter/material.dart';

/// Color tokens for the Peonia design system.
///
/// 1:1 mapping of the riego app's `AppColors` scales plus the semantic
/// surface colors that were previously scattered in `app_theme.dart`.
abstract final class PeoniaColors {
  // ── Primary — Green (plant / nature) ──────────────────────────────────────
  static const Color green50 = Color(0xFFE8F6EC);
  static const Color green100 = Color(0xFFD1EEDB);
  static const Color green200 = Color(0xFFBAE5C5);
  static const Color green300 = Color(0xFFA3DCAF);
  static const Color green400 = Color(0xFF8BD499);
  static const Color green500 = Color(0xFF1AA33E);
  static const Color green600 = Color(0xFF158232);
  static const Color green700 = Color(0xFF106225);
  static const Color green800 = Color(0xFF0A4119);
  static const Color green900 = Color(0xFF05210C);

  // ── Secondary — Blue (water) ──────────────────────────────────────────────
  static const Color blue50 = Color(0xFFE6F0FA);
  static const Color blue100 = Color(0xFFCCE1F5);
  static const Color blue200 = Color(0xFFB3D2F1);
  static const Color blue300 = Color(0xFF99C3EC);
  static const Color blue400 = Color(0xFF66A3E0);
  static const Color blue500 = Color(0xFF0068CF);
  static const Color blue600 = Color(0xFF004991);
  static const Color blue700 = Color(0xFF0053A6);
  static const Color blue800 = Color(0xFF00437E);
  static const Color blue900 = Color(0xFF002A53);

  // ── Accent — Orange (sun / heat) ──────────────────────────────────────────
  static const Color orange50 = Color(0xFFFFF5EC);
  static const Color orange100 = Color(0xFFFFEAD9);
  static const Color orange200 = Color(0xFFFFD8A9);
  static const Color orange300 = Color(0xFFFFC578);
  static const Color orange400 = Color(0xFFFFA84C);
  static const Color orange500 = Color(0xFFFF9600);
  static const Color orange600 = Color(0xFFCC7838);
  static const Color orange700 = Color(0xFF995A28);
  static const Color orange800 = Color(0xFF663D18);
  static const Color orange900 = Color(0xFF331F08);

  // ── Brand — Peony (rose, el color de la flor / logotipo) ──────────────────
  static const Color peony300 = Color(0xFFF48FB1);
  static const Color peony500 = Color(0xFFEC407A);
  static const Color peony700 = Color(0xFFC2185B);

  // ── Neutral ───────────────────────────────────────────────────────────────
  static const Color neutral50 = Color(0xFFF4F5F5);
  static const Color neutral100 = Color(0xFFE8EAEB);
  static const Color neutral200 = Color(0xFFCDCFD1);
  static const Color neutral300 = Color(0xFFB2B6BA);
  static const Color neutral400 = Color(0xFF788087);
  static const Color neutral500 = Color(0xFF525960);
  static const Color neutral600 = Color(0xFF353A3F);
  static const Color neutral700 = Color(0xFF23282C);
  static const Color neutral800 = Color(0xFF1F2B37);
  static const Color neutral900 = Color(0xFF131C25);

  // ── Warning — Yellow ──────────────────────────────────────────────────────
  static const Color yellow50 = Color(0xFFFFF8E2);
  static const Color yellow100 = Color(0xFFFFF3CD);
  static const Color yellow500 = Color(0xFFFFC107);
  static const Color yellow600 = Color(0xFFCC9A06);

  // ── Error — Red ───────────────────────────────────────────────────────────
  static const Color red50 = Color(0xFFFFEBEE);
  static const Color red100 = Color(0xFFFFCDD2);
  static const Color red500 = Color(0xFFF44336);
  static const Color red600 = Color(0xFFE53935);

  // ── Generic ───────────────────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color border = Color(0xFFDFE8F0);

  // ── Semantic surfaces (from app_theme.dart) ───────────────────────────────
  static const Color primaryLight = green500;
  static const Color primaryDark = green400;
  static const Color cardLight = Color(0xFFFAFAFA);
  static const Color cardDark = Color(0xFF13131B);
  static const Color scaffoldLight = Color(0xFFEFF1F3);
  static const Color scaffoldDark = Color(0xFF00000A);
}
