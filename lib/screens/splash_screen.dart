import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/atmosphere.dart';
import 'dashboard_screen.dart';

/// Opening screen: an eight-pointed star is drawn line by line in gold
/// around the Rabbani mark, then the title and tagline settle in. One tap
/// (or Enter/Space) opens the dashboard. With reduced motion everything is
/// shown at once.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _c.value = 1;
    } else if (_c.value == 0 && !_c.isAnimating) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _go() {
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen()));
  }

  Animation<double> _seg(double a, double b, [Curve curve = AppMotion.curve]) =>
      CurvedAnimation(parent: _c, curve: Interval(a, b, curve: curve));

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final size = MediaQuery.sizeOf(context);
    final narrow = size.width < 560;
    final mark = narrow ? 168.0 : 208.0;

    final draw = _seg(0.0, 0.55, Curves.easeInOutCubic);
    final logo = _seg(0.35, 0.65);
    final title = _seg(0.5, 0.8);
    final tagline = _seg(0.62, 0.9);
    final cta = _seg(0.8, 1.0);

    Widget rise(Animation<double> a, Widget child) => AnimatedBuilder(
      animation: a,
      builder: (context, ch) => Opacity(
        opacity: a.value,
        child: Transform.translate(offset: Offset(0, (1 - a.value) * 12), child: ch),
      ),
      child: child,
    );

    return Scaffold(
      backgroundColor: c.bg,
      body: PageBackdrop(
        child: Semantics(
          button: true,
          child: InkWell(
            onTap: _go,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                      dimension: mark,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: draw,
                            builder: (context, _) => CustomPaint(
                              size: Size.square(mark),
                              painter: _DrawnStarPainter(progress: draw.value, color: c.gold, faint: c.rule),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: logo,
                            builder: (context, child) => Opacity(
                              opacity: logo.value,
                              child: Transform.scale(scale: 0.92 + 0.08 * logo.value, child: child),
                            ),
                            child: Container(
                              width: mark * 0.42,
                              height: mark * 0.42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: c.gold, width: 1.5),
                              ),
                              padding: const EdgeInsets.all(3),
                              child: ClipOval(
                                child: Image.asset('assets/images/rabbani_mark_circle.png', fit: BoxFit.cover),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: narrow ? 28 : 36),
                    rise(
                      title,
                      Text(
                        'اللغة العربية الربانية',
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: AppTheme.displayFont,
                          fontWeight: FontWeight.w700,
                          fontSize: narrow ? 40 : 56,
                          height: 1.3,
                          color: c.text,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    rise(
                      tagline,
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Text(
                          'كِتَابٌ يَجْمَعُ بَيْنَ تَعَلُّمِ اللُّغَةِ وَتَرْسِيخِ الْقِيَمِ الرَّبَّانِيَّةِ فِي آنٍ وَاحِدٍ',
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontFamily: AppTheme.arabicFont,
                            fontSize: narrow ? 18 : 20,
                            color: c.textMuted,
                            height: 1.9,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: narrow ? 36 : 48),
                    FadeTransition(
                      opacity: cta,
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            textDirection: TextDirection.rtl,
                            children: [
                              Text(
                                'انقر للبدء في التعلم',
                                style: TextStyle(
                                  fontFamily: AppTheme.uiFont,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: c.accent,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Icon(Icons.arrow_forward_rounded, color: c.accent, size: 18),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Container(width: 36, height: 1.5, color: c.gold),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Two squares rotated 45° from each other (an eight-pointed star), with an
/// inner circle — stroked progressively so it reads as being drawn by a
/// pen. A faint full outline sits underneath from the start.
class _DrawnStarPainter extends CustomPainter {
  _DrawnStarPainter({required this.progress, required this.color, required this.faint});
  final double progress;
  final Color color;
  final Color faint;

  Path _shape(Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 * 0.98;
    final s = r * 0.707;
    final path = Path();
    for (final rot in [0.0, math.pi / 4]) {
      final pts = [
        for (var i = 0; i < 4; i++)
          c + Offset(math.cos(rot + math.pi / 4 + i * math.pi / 2) * r, math.sin(rot + math.pi / 4 + i * math.pi / 2) * r),
      ];
      path.addPolygon(pts, true);
    }
    path.addOval(Rect.fromCircle(center: c, radius: s * 0.86));
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _shape(size);
    canvas.drawPath(
      path,
      Paint()
        ..color = faint.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    if (progress <= 0) return;
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final metrics = path.computeMetrics().toList();
    final total = metrics.fold<double>(0, (a, m) => a + m.length);
    var remaining = total * progress;
    for (final m in metrics) {
      if (remaining <= 0) break;
      final len = math.min(remaining, m.length);
      canvas.drawPath(m.extractPath(0, len), pen);
      remaining -= len;
    }
  }

  @override
  bool shouldRepaint(covariant _DrawnStarPainter old) =>
      old.progress != progress || old.color != color || old.faint != faint;
}
