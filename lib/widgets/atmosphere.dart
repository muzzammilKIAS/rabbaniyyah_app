import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Draws one eight-pointed star motif — two squares overlapped at 45°
/// with a small rosette at the centre, the classic geometric building
/// block of Islamic ornament. Shared by [GeometricPatternOverlay] (tiled
/// across a background) and [GeometricCornerMotif] (a single accent on a
/// card corner). Ported from aplikasi_haji_pintar's shared motif painter.
void drawStarMotif(Canvas canvas, Offset center, double r, Paint paint) {
  final s = r * 0.86;
  final square = Path()
    ..addPolygon(<Offset>[
      center + Offset(-s, -s),
      center + Offset(s, -s),
      center + Offset(s, s),
      center + Offset(-s, s),
    ], true);
  canvas.drawPath(square, paint);
  canvas.save();
  canvas.translate(center.dx, center.dy);
  canvas.rotate(math.pi / 4);
  canvas.translate(-center.dx, -center.dy);
  canvas.drawPath(square, paint);
  canvas.restore();
  canvas.drawCircle(center, r * 0.22, paint);
}

/// Faint, full-bleed repeating geometric pattern — a subtle nod to
/// manuscript/mosque ornament, never strong enough to compete with content.
class GeometricPatternOverlay extends StatelessWidget {
  const GeometricPatternOverlay({super.key, required this.color, this.opacity = 0.045});
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(painter: _PatternPainter(color: color.withValues(alpha: opacity))),
      ),
    );
  }
}

class _PatternPainter extends CustomPainter {
  _PatternPainter({required this.color});
  final Color color;
  static const double _tile = 132;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final cols = (size.width / _tile).ceil() + 1;
    final rows = (size.height / _tile).ceil() + 1;
    for (var row = -1; row < rows; row++) {
      for (var col = -1; col < cols; col++) {
        final center = Offset(col * _tile + _tile / 2, row * _tile + _tile / 2);
        drawStarMotif(canvas, center, _tile * 0.5, stroke);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PatternPainter old) => old.color != color;
}

/// A single star motif for a card corner — usually positioned slightly
/// off-canvas so it's clipped by the card's rounded corner.
class GeometricCornerMotif extends StatelessWidget {
  const GeometricCornerMotif({super.key, required this.color, this.size = 84});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(size: Size(size, size), painter: _CornerPainter(color: color)),
    );
  }
}

class _CornerPainter extends CustomPainter {
  _CornerPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    drawStarMotif(canvas, Offset(size.width / 2, size.height / 2), size.width / 2, stroke);
  }

  @override
  bool shouldRepaint(covariant _CornerPainter old) => old.color != color;
}

/// Plays a fade + slide-up entrance for [child] over the slice
/// [start, end] of [controller]'s 0..1 timeline — used to stagger a
/// page's sections in from top to bottom instead of popping in at once.
class Staggered extends StatelessWidget {
  const Staggered({super.key, required this.controller, required this.start, required this.end, required this.child});
  final AnimationController controller;
  final double start;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Reduced motion: show content immediately, no fade/slide.
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    final fade = CurvedAnimation(parent: controller, curve: Interval(start, end, curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: fade,
      child: AnimatedBuilder(
        animation: fade,
        builder: (context, innerChild) => Transform.translate(offset: Offset(0, (1 - fade.value) * 10), child: innerChild),
        child: child,
      ),
    );
  }
}

/// Full-bleed page background shared by every screen: flat paper. Earlier
/// versions layered a gradient, a tiled pattern and two "breathing" glow
/// discs here; the page now lets the content and its rules carry it.
class PageBackdrop extends StatelessWidget {
  const PageBackdrop({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.colors.bg,
    // Fill the whole body even when the content is shorter than the window.
    child: LayoutBuilder(
      builder: (context, box) => box.hasBoundedHeight && box.hasBoundedWidth
          ? SizedBox(width: box.maxWidth, height: box.maxHeight, child: child)
          : child,
    ),
  );
}

/// A small eight-pointed star (two overlapped squares), the one ornament
/// the design uses — as a list marker, a section mark and a rule centre.
class StarGlyph extends StatelessWidget {
  const StarGlyph({super.key, this.size = 10, this.color, this.filled = true});
  final double size;
  final Color? color;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _StarGlyphPainter(color ?? context.colors.gold, filled),
      ),
    );
  }
}

class _StarGlyphPainter extends CustomPainter {
  _StarGlyphPainter(this.color, this.filled);
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final c = Offset(r, r);
    final paint = Paint()
      ..color = color
      ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = 1
      ..isAntiAlias = true;
    final path = Path();
    for (var i = 0; i < 16; i++) {
      final a = -math.pi / 2 + i * math.pi / 8;
      final rr = i.isEven ? r : r * 0.62;
      final p = c + Offset(math.cos(a) * rr, math.sin(a) * rr);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _StarGlyphPainter old) => old.color != color || old.filled != filled;
}

/// A hairline with a star at its centre — the manuscript "fasl" mark that
/// separates blocks of a page.
class OrnamentRule extends StatelessWidget {
  const OrnamentRule({super.key, this.width, this.color});
  final double? width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final line = Expanded(child: Container(height: 1, color: color ?? c.rule));
    return SizedBox(
      width: width,
      child: Row(
        mainAxisSize: width == null ? MainAxisSize.max : MainAxisSize.min,
        children: [
          line,
          Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: StarGlyph(size: 9, color: c.gold)),
          line,
        ],
      ),
    );
  }
}
