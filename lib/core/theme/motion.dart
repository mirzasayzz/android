import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

/// Motion tokens used throughout the experience for consistent timings/curves.
class MotionTokens extends ThemeExtension<MotionTokens> {
  /// Durations
  final Duration fast;
  final Duration medium;
  final Duration slow;

  /// Curves
  final Curve emphasized;
  final Curve emphasizedDecelerate;
  final Curve emphasizedAccelerate;
  final Curve standard;
  final Curve gentle;

  const MotionTokens({
    required this.fast,
    required this.medium,
    required this.slow,
    required this.emphasized,
    required this.emphasizedDecelerate,
    required this.emphasizedAccelerate,
    required this.standard,
    required this.gentle,
  });

  const MotionTokens.light()
      : fast = const Duration(milliseconds: 150),
        medium = const Duration(milliseconds: 240),
        slow = const Duration(milliseconds: 360),
        emphasized = Curves.easeInOutCubicEmphasized,
        emphasizedDecelerate = Curves.easeOutCubic,
        emphasizedAccelerate = Curves.easeInCubic,
        standard = Curves.easeInOut,
        gentle = Curves.easeOutQuad;

  const MotionTokens.dark()
      : fast = const Duration(milliseconds: 150),
        medium = const Duration(milliseconds: 240),
        slow = const Duration(milliseconds: 360),
        emphasized = Curves.easeInOutCubicEmphasized,
        emphasizedDecelerate = Curves.easeOutCubic,
        emphasizedAccelerate = Curves.easeInCubic,
        standard = Curves.easeInOut,
        gentle = Curves.easeOutQuad;

  @override
  MotionTokens copyWith({
    Duration? fast,
    Duration? medium,
    Duration? slow,
    Curve? emphasized,
    Curve? emphasizedDecelerate,
    Curve? emphasizedAccelerate,
    Curve? standard,
    Curve? gentle,
  }) {
    return MotionTokens(
      fast: fast ?? this.fast,
      medium: medium ?? this.medium,
      slow: slow ?? this.slow,
      emphasized: emphasized ?? this.emphasized,
      emphasizedDecelerate: emphasizedDecelerate ?? this.emphasizedDecelerate,
      emphasizedAccelerate: emphasizedAccelerate ?? this.emphasizedAccelerate,
      standard: standard ?? this.standard,
      gentle: gentle ?? this.gentle,
    );
  }

  @override
  ThemeExtension<MotionTokens> lerp(ThemeExtension<MotionTokens>? other, double t) {
    if (other is! MotionTokens) {
      return this;
    }
    return MotionTokens(
      fast: Duration(milliseconds: (fast.inMilliseconds + (other.fast.inMilliseconds - fast.inMilliseconds) * t).round()),
      medium: Duration(milliseconds: (medium.inMilliseconds + (other.medium.inMilliseconds - medium.inMilliseconds) * t).round()),
      slow: Duration(milliseconds: (slow.inMilliseconds + (other.slow.inMilliseconds - slow.inMilliseconds) * t).round()),
      emphasized: t > 0.5 ? other.emphasized : emphasized,
      emphasizedDecelerate: other.emphasizedDecelerate,
      emphasizedAccelerate: other.emphasizedAccelerate,
      standard: other.standard,
      gentle: other.gentle,
    );
  }
}

extension MotionTheme on BuildContext {
  MotionTokens get motion => Theme.of(this).extension<MotionTokens>() ?? const MotionTokens.light();
}
