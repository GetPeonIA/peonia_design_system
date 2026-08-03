import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_typography.dart';

/// App bar for the Peonia design system.
///
/// Implements [PreferredSizeWidget] so it can be passed directly to
/// [PeoniaScaffold.appBar] or Flutter's [Scaffold.appBar].
///
/// If [titleWidget] is provided it takes precedence over [title]. The bar
/// is transparent with no elevation by default, matching the Peonia visual
/// language.
class PeoniaAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PeoniaAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.elevation = 0,
    this.centerTitle = true,
  });

  /// Text displayed as the bar title. Rendered with [PeoniaTypography.title].
  final String? title;

  /// Custom title widget. When provided, overrides [title].
  final Widget? titleWidget;

  /// Widget shown at the start of the bar (e.g. a back button).
  final Widget? leading;

  /// Widgets shown at the end of the bar.
  final List<Widget>? actions;

  /// Bar background color. Defaults to [Colors.transparent].
  final Color? backgroundColor;

  /// Elevation of the bar shadow. Defaults to 0.
  final double elevation;

  /// Whether the title is centered. Defaults to true.
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ??
          (title != null
              ? Text(title!, style: PeoniaTypography.title)
              : null),
      leading: leading,
      actions: actions,
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: elevation,
      centerTitle: centerTitle,
      scrolledUnderElevation: 0,
    );
  }
}

/// Root screen scaffold for the Peonia design system.
///
/// Wraps Flutter's [Scaffold] with Peonia defaults: the background colour
/// falls back to [ThemeData.scaffoldBackgroundColor] so light/dark themes
/// are respected without hardcoding a hex value.
class PeoniaScaffold extends StatelessWidget {
  const PeoniaScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.backgroundColor,
    this.resizeToAvoidBottomInset = true,
    this.extendBodyBehindAppBar = false,
  });

  /// Optional app bar. Prefer [PeoniaAppBar] for design-system consistency,
  /// but any [PreferredSizeWidget] is accepted (e.g. AppBar with a custom
  /// `bottom` slot).
  final PreferredSizeWidget? appBar;

  /// Primary content of the screen.
  final Widget body;

  /// Optional bottom navigation bar.
  final Widget? bottomNavigationBar;

  /// Optional floating action button.
  final Widget? floatingActionButton;

  /// Background colour. Defaults to [ThemeData.scaffoldBackgroundColor].
  final Color? backgroundColor;

  /// Whether the body resizes when the keyboard appears. Defaults to true.
  final bool resizeToAvoidBottomInset;

  /// Whether the body extends behind the app bar. Defaults to false.
  final bool extendBodyBehindAppBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: body,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      backgroundColor:
          backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }
}
