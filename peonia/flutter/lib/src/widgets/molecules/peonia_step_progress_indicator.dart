import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';

/// A horizontal step-progress indicator that visualises a multi-step flow.
///
/// Each step is represented by a circle dot connected to the next step by a
/// thin horizontal line.  Steps are coloured with [tone]'s foreground colour
/// when completed or active, and with [ColorScheme.surfaceContainerHighest]
/// when upcoming.
///
/// ### Step status (by index [i]):
/// - **completed** — `i < currentStep` → filled circle with a check icon.
/// - **active**    — `i == currentStep` → filled circle with step number.
/// - **upcoming**  — `i > currentStep`  → outlined circle, no content.
class PeoniaStepProgressIndicator extends StatelessWidget {
  const PeoniaStepProgressIndicator({
    super.key,
    required this.steps,
    required this.currentStep,
    this.labels,
    this.tone = PeoniaBadgeTone.success,
  }) : assert(steps > 0, 'steps must be at least 1'),
       assert(currentStep >= 0, 'currentStep must be >= 0');

  /// Total number of steps.
  final int steps;

  /// Zero-based index of the currently active step.
  ///
  /// - 0  → no step completed, first step is active.
  /// - 1  → first step completed, second step is active.
  /// - >= [steps] → all steps completed.
  final int currentStep;

  /// Optional label for each step.  Must have the same length as [steps] when
  /// provided.
  final List<String>? labels;

  /// Semantic tone used to colour completed / active steps.
  final PeoniaBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    assert(
      labels == null || labels!.length == steps,
      'labels.length must equal steps when provided',
    );

    final Brightness brightness = Theme.of(context).brightness;
    final Color fgColor = tone.foreground(brightness);
    final Color mutedColor =
        Theme.of(context).colorScheme.surfaceContainerHighest;

    // The list interleaves step-dots (even indices) and connector lines (odd).
    final int itemCount = steps * 2 - 1;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(itemCount, (index) {
        // ── Connector line ────────────────────────────────────────────────
        if (index.isOdd) {
          final int stepIndex = index ~/ 2;
          final bool isCompleted = stepIndex < currentStep;
          return Expanded(
            child: Padding(
              // Vertically centre the line with the dot area.
              padding: const EdgeInsets.only(top: 11),
              child: Container(
                height: 2,
                color: isCompleted ? fgColor : mutedColor,
              ),
            ),
          );
        }

        // ── Step dot ──────────────────────────────────────────────────────
        final int stepIndex = index ~/ 2;
        final bool isCompleted = stepIndex < currentStep;
        final bool isActive = stepIndex == currentStep;
        final double dotSize = isActive ? 24.0 : 20.0;

        Widget dot = Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (isCompleted || isActive) ? fgColor : Colors.transparent,
            border: Border.all(
              color: (isCompleted || isActive) ? fgColor : mutedColor,
              width: 2,
            ),
          ),
          child: isCompleted
              ? Icon(
                  Icons.check,
                  size: dotSize * 0.55,
                  color: Colors.white,
                )
              : isActive
              ? Center(
                  child: Text(
                    '${stepIndex + 1}',
                    style: PeoniaTypography.caption.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : null,
        );

        if (labels != null && stepIndex < labels!.length) {
          dot = Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              dot,
              const SizedBox(height: PeoniaSpacing.xxs),
              Text(
                labels![stepIndex],
                style: PeoniaTypography.caption,
              ),
            ],
          );
        }

        return dot;
      }),
    );
  }
}
