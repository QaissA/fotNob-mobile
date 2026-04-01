import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── Controllers ──────────────────────────────────────────────────────────
  late final AnimationController _pitchCtrl;
  late final AnimationController _logoCtrl;
  late final AnimationController _taglineCtrl;
  late final AnimationController _scanCtrl;

  // ── Pitch: fade + scale 0.8 → 1.0  (0ms – 600ms) ────────────────────────
  late final Animation<double> _pitchFade;
  late final Animation<double> _pitchScale;

  // ── App name: fade + slide up  (400ms – 900ms) ────────────────────────────
  late final Animation<double> _logoFade;
  late final Animation<Offset> _logoSlide;

  // ── Tagline: fade  (700ms – 1100ms) ──────────────────────────────────────
  late final Animation<double> _taglineFade;

  // ── Scan line: sweeps left → right  (1100ms – 1800ms) ────────────────────
  late final Animation<double> _scanProgress;

  @override
  void initState() {
    super.initState();

    _pitchCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _pitchFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _pitchCtrl, curve: Curves.easeOut),
    );
    _pitchScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pitchCtrl, curve: Curves.easeOutCubic),
    );

    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut),
    );
    _logoSlide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOutCubic),
    );

    _taglineCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _taglineFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _taglineCtrl, curve: Curves.easeOut),
    );

    _scanCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scanProgress = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scanCtrl, curve: Curves.easeInOut),
    );

    _runSequence();
  }

  Future<void> _runSequence() async {
    _pitchCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _logoCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    _taglineCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _scanCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;
    context.go('/scores');
  }

  @override
  void dispose() {
    _pitchCtrl.dispose();
    _logoCtrl.dispose();
    _taglineCtrl.dispose();
    _scanCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── 1. Pitch diagram ────────────────────────────────────────────
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _pitchCtrl,
              builder: (context, _) => Opacity(
                opacity: _pitchFade.value,
                child: Transform.scale(
                  scale: _pitchScale.value,
                  child: CustomPaint(
                    painter: _PitchPainter(),
                    size: Size(size.width, size.height),
                  ),
                ),
              ),
            ),
          ),

          // ── 2. Green scanning line ──────────────────────────────────────
          AnimatedBuilder(
            animation: _scanCtrl,
            builder: (context, _) {
              final y = size.height * 0.75;
              final x = (_scanProgress.value * (size.width + 60)) - 60;
              return Positioned(
                left: x,
                top: y - 1,
                child: Container(
                  width: 60,
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0),
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // ── 3. Icon + name + tagline ────────────────────────────────────
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Football icon
                AnimatedBuilder(
                  animation: _logoCtrl,
                  builder: (context, child) => Opacity(
                    opacity: _logoFade.value,
                    child: SlideTransition(
                      position: _logoSlide,
                      child: child,
                    ),
                  ),
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.sports_soccer,
                      color: AppColors.primary,
                      size: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // App name
                AnimatedBuilder(
                  animation: _logoCtrl,
                  builder: (context, child) => Opacity(
                    opacity: _logoFade.value,
                    child: SlideTransition(
                      position: _logoSlide,
                      child: child,
                    ),
                  ),
                  child: const Text(
                    'FotNob',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 52,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -2.0,
                      color: AppColors.onSurface,
                      height: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Tagline
                AnimatedBuilder(
                  animation: _taglineCtrl,
                  builder: (context, child) => Opacity(
                    opacity: _taglineFade.value,
                    child: child,
                  ),
                  child: const Text(
                    'Live scores. Every match.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.4,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── 4. Pulsing dots at bottom ───────────────────────────────────
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _scanCtrl,
              builder: (context, child) => Opacity(
                opacity: _scanProgress.value,
                child: child,
              ),
              child: const _PulsingDots(),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Pitch CustomPainter
// ─────────────────────────────────────────────────────────────────────────────

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final spotPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;
    const inset = 32.0;

    // Outer border
    canvas.drawRect(
      Rect.fromLTRB(inset, inset, size.width - inset, size.height - inset),
      paint,
    );

    // Centre circle + spot
    canvas.drawCircle(Offset(cx, cy), size.width * 0.18, paint);
    canvas.drawCircle(Offset(cx, cy), 4, spotPaint);

    // Halfway line
    canvas.drawLine(Offset(inset, cy), Offset(size.width - inset, cy), paint);

    // Penalty areas
    final penW = size.width * 0.55;
    final penH = size.height * 0.16;
    canvas.drawRect(
      Rect.fromLTWH(cx - penW / 2, inset, penW, penH),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx - penW / 2, size.height - inset - penH, penW, penH),
      paint,
    );

    // Goal areas
    final goalW = size.width * 0.28;
    final goalH = size.height * 0.07;
    canvas.drawRect(
      Rect.fromLTWH(cx - goalW / 2, inset, goalW, goalH),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(cx - goalW / 2, size.height - inset - goalH, goalW, goalH),
      paint,
    );

    // Penalty spots
    final penSpotY = inset + penH * 0.65;
    canvas.drawCircle(Offset(cx, penSpotY), 3.5, spotPaint);
    canvas.drawCircle(
      Offset(cx, size.height - inset - penH * 0.65),
      3.5,
      spotPaint,
    );

    // Corner arcs
    const cr = 14.0;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(inset, inset), radius: cr),
      0,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(size.width - inset, inset), radius: cr),
      math.pi / 2,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(inset, size.height - inset), radius: cr),
      -math.pi / 2,
      math.pi / 2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width - inset, size.height - inset), radius: cr),
      math.pi,
      math.pi / 2,
      false,
      paint,
    );

    // Penalty arcs (D)
    final arcR = size.width * 0.13;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, penSpotY), radius: arcR),
      0.55,
      2.04,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(cx, size.height - inset - penH * 0.65), radius: arcR),
      3.7,
      2.04,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_PitchPainter oldDelegate) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Pulsing dots loading indicator
// ─────────────────────────────────────────────────────────────────────────────

class _PulsingDots extends StatefulWidget {
  const _PulsingDots();

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (i) {
          final t = (_ctrl.value + i * 0.33) % 1.0;
          final v = math.sin(t * math.pi);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Opacity(
              opacity: (0.3 + v * 0.7).clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, -v * 6),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
