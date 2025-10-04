import 'dart:ui';

import 'package:flutter/material.dart';

import 'colors.dart';
import 'motion.dart';

/// Premium glassmorphic container with configurable blur, gradients, and strokes.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(24),
    this.margin,
    this.borderRadius = 24,
    this.child,
    this.gradient,
    this.borderColor,
    this.borderWidth = 1.0,
    this.shadowColor,
    this.clipBehavior = Clip.antiAlias,
    this.blurSigma = 30,
  });

  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Widget? child;
  final Gradient? gradient;
  final Color? borderColor;
  final double borderWidth;
  final Color? shadowColor;
  final Clip clipBehavior;
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colors = isDark
        ? [AppColors.darkGlass, AppColors.overlayDark]
        : [AppColors.lightGlass, AppColors.overlayLight];

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius + 6),
        boxShadow: [
          BoxShadow(
            color: (shadowColor ?? theme.shadowColor).withOpacity(0.2),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        clipBehavior: clipBehavior,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: AnimatedContainer(
            duration: context.motion.medium,
            curve: context.motion.emphasized,
            decoration: BoxDecoration(
              gradient: gradient ?? LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
              border: Border.all(
                color: (borderColor ?? AppColors.glassStroke).withOpacity(0.6),
                width: borderWidth,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.glassShadow,
                  blurRadius: 12,
                  spreadRadius: -2,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Animated gradient background with parallax orbs.
class PremiumGradientBackground extends StatefulWidget {
  const PremiumGradientBackground({
    super.key,
    this.child,
    this.gradient,
    this.enableOrbs = true,
  });

  final Widget? child;
  final Gradient? gradient;
  final bool enableOrbs;

  @override
  State<PremiumGradientBackground> createState() => _PremiumGradientBackgroundState();
}

class _PremiumGradientBackgroundState extends State<PremiumGradientBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 20))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gradient = widget.gradient ?? const LinearGradient(colors: AppColors.auroraGradient, begin: Alignment.topLeft, end: Alignment.bottomRight);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _AuraPainter(
            progress: _controller.value,
            enableOrbs: widget.enableOrbs,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: gradient),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

class _AuraPainter extends CustomPainter {
  _AuraPainter({required this.progress, required this.enableOrbs});

  final double progress;
  final bool enableOrbs;

  @override
  void paint(Canvas canvas, Size size) {
    if (!enableOrbs) return;

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);

    final offset1 = Offset(
      size.width * 0.2 + 30 * (progress - 0.5),
      size.height * 0.3 + 20 * (0.5 - progress),
    );
    final offset2 = Offset(
      size.width * 0.7 + 40 * (0.5 - progress),
      size.height * 0.6 + 30 * (progress - 0.5),
    );

    paint.color = const Color(0x66FFFFFF);
    canvas.drawCircle(offset1, size.width * 0.25, paint);

    paint.color = const Color(0x446366F1);
    canvas.drawCircle(offset2, size.width * 0.3, paint);
  }

  @override
  bool shouldRepaint(_AuraPainter oldDelegate) => oldDelegate.progress != progress || oldDelegate.enableOrbs != enableOrbs;
}
