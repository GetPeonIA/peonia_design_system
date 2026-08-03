import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_motion.dart';
import '../../generated/tokens/peonia_typography.dart';

/// A molecule that renders a block of text truncated to [maxLines] with an
/// expand / collapse toggle button shown only when the text actually overflows.
class PeoniaExpandableDescription extends StatefulWidget {
  const PeoniaExpandableDescription({
    super.key,
    required this.text,
    this.maxLines = 3,
    required this.expandLabel,
    required this.collapseLabel,
    this.style,
  });

  /// The full body text to display.
  final String text;

  /// Maximum lines shown in collapsed state. Defaults to 3.
  final int maxLines;

  /// Label for the button that reveals the full text.
  final String expandLabel;

  /// Label for the button that hides the overflow.
  final String collapseLabel;

  /// Override the default body text style.
  final TextStyle? style;

  @override
  State<PeoniaExpandableDescription> createState() =>
      _PeoniaExpandableDescriptionState();
}

class _PeoniaExpandableDescriptionState
    extends State<PeoniaExpandableDescription> {
  bool _expanded = false;
  bool _hasOverflow = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkOverflow(context));
  }

  void _checkOverflow(BuildContext context) {
    final effectiveStyle = widget.style ??
        PeoniaTypography.body.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        );

    final tp = TextPainter(
      text: TextSpan(text: widget.text, style: effectiveStyle),
      maxLines: widget.maxLines,
      textDirection: Directionality.of(context),
    );
    tp.layout(maxWidth: context.size?.width ?? double.infinity);

    if (mounted) {
      setState(() => _hasOverflow = tp.didExceedMaxLines);
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = widget.style ??
        PeoniaTypography.body.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedCrossFade(
          duration: PeoniaMotion.base,
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          firstChild: Text(
            widget.text,
            style: effectiveStyle,
            maxLines: widget.maxLines,
            overflow: TextOverflow.ellipsis,
          ),
          secondChild: Text(
            widget.text,
            style: effectiveStyle,
          ),
        ),
        if (_hasOverflow)
          TextButton(
            onPressed: () => setState(() => _expanded = !_expanded),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              _expanded ? widget.collapseLabel : widget.expandLabel,
              style: PeoniaTypography.label.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
      ],
    );
  }
}
