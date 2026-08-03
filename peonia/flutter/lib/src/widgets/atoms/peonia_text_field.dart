import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../generated/tokens/peonia_radius.dart';

/// Standard text input for the Peonia design system.
class PeoniaTextField extends StatelessWidget {
  const PeoniaTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.errorText,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixText,
    this.helperText,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.inputFormatters,
    this.autofillHints,
  });

  final TextEditingController? controller;

  /// Floating label text.
  final String? label;

  /// Placeholder text.
  final String? hint;

  /// Error message shown below the field.
  final String? errorText;

  final TextInputType? keyboardType;
  final bool obscureText;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  /// Static text shown after the input (e.g. a unit like "hours/day").
  final String? suffixText;

  /// Helper message shown below the field.
  final String? helperText;

  final TextCapitalization textCapitalization;

  final bool enabled;

  final List<TextInputFormatter>? inputFormatters;

  /// Autofill hints forwarded to [TextField.autofillHints].
  ///
  /// Use [AutofillHints.email] / [AutofillHints.password] on auth fields so
  /// that the OS password manager can associate the fields correctly — even
  /// when the field is mounted inside an [Offstage] before it becomes visible
  /// (which is required by the progressive-disclosure pattern in the login
  /// screen, see migration/screens/09-login/doc.md §10).
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      onChanged: onChanged,
      textCapitalization: textCapitalization,
      enabled: enabled,
      inputFormatters: inputFormatters,
      autofillHints: autofillHints,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixText: suffixText,
        helperText: helperText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(PeoniaRadius.md),
        ),
      ),
    );
  }
}
