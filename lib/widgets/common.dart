import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/arabic_text.dart';
import '../utils/fullscreen.dart' as fullscreen;
import 'atmosphere.dart';

/// Arabic text that respects the global "baris" (tashkeel) toggle — shows
/// [text] as authored when the toggle is on, or with diacritics stripped
/// when off. Never touches the student's own typed input.
class TashkeelText extends StatelessWidget {
  const TashkeelText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.font = AppTheme.arabicFont,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final String font;

  @override
  Widget build(BuildContext context) {
    final on = context.select<AppState, bool>((s) => s.tashkeelOn);
    return Text(
      on ? text : stripTashkeel(text),
      textAlign: textAlign,
      style: (style ?? const TextStyle()).copyWith(fontFamily: font),
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.child, this.margin});
  final Widget child;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final narrow = MediaQuery.sizeOf(context).width < 520;
    return Container(
      margin: margin ?? const EdgeInsets.only(top: 16),
      padding: EdgeInsets.all(narrow ? 18 : 26),
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.border),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: child,
    );
  }
}

// Decorative emoji in headings and titles (the source data marks card
// headings with them). The words stay exactly as written; the emoji is drawn
// as a matching line icon, or left out where it is only decoration.
const _emojiClass = r'(?:[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}][\u{FE0F}\u{200D}]*)+';
final _leadingEmoji = RegExp('^\\s*($_emojiClass)\\s*', unicode: true);
final _trailingEmoji = RegExp('\\s*($_emojiClass)\\s*\$', unicode: true);

IconData? _iconForEmoji(String e) {
  final k = e.replaceAll('\u{FE0F}', '');
  return switch (k) {
    '✍' => Icons.edit_outlined,
    '📖' => Icons.menu_book_outlined,
    '📋' => Icons.assignment_outlined,
    '👥' => Icons.forum_outlined,
    '💭' => Icons.chat_bubble_outline_rounded,
    '💡' => Icons.lightbulb_outline_rounded,
    '🎧' => Icons.headphones_outlined,
    '🗣' => Icons.record_voice_over_outlined,
    '🎬' => Icons.movie_outlined,
    '🎙' => Icons.mic_none_rounded,
    '🌟' || '⭐' => Icons.star_border_rounded,
    '📢' => Icons.graphic_eq_rounded,
    '🎯' => Icons.track_changes_rounded,
    '📝' => Icons.edit_note_rounded,
    '🔊' => Icons.volume_up_outlined,
    _ => null,
  };
}

/// Splits a decorative emoji off the start of [text] and maps it to an icon.
/// Any emoji left at the end is dropped from the displayed words.
({IconData? icon, String text}) splitDecorativeEmoji(String text) {
  IconData? icon;
  var rest = text;
  final lead = _leadingEmoji.firstMatch(rest);
  if (lead != null) {
    icon = _iconForEmoji(lead.group(1)!);
    rest = rest.substring(lead.end);
  }
  rest = rest.replaceFirst(_trailingEmoji, '');
  return (icon: icon, text: rest.isEmpty ? text : rest);
}

class CardHeading extends StatelessWidget {
  const CardHeading(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final parts = splitDecorativeEmoji(text);
    final label = Text(
      stripTashkeel(parts.text),
      style: TextStyle(
        fontFamily: AppTheme.headingFont,
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: c.text,
      ),
    );
    return Semantics(
      header: true,
      child: parts.icon == null
          ? label
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(parts.icon, size: 20, color: c.gold),
                ),
                const SizedBox(width: 10),
                Flexible(child: label),
              ],
            ),
    );
  }
}

class CardInstruction extends StatelessWidget {
  const CardInstruction(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final on = context.select<AppState, bool>((s) => s.tashkeelOn);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        on ? text : stripTashkeel(text),
        style: TextStyle(
          fontFamily: AppTheme.instructionFont,
          fontSize: 17,
          color: context.colors.textMuted,
          height: 1.7,
        ),
      ),
    );
  }
}

/// A section heading inside a lesson: a gold star, the section name set
/// large in Amiri, and a hairline running to the end of the column — the
/// way a chapter opens in a printed kitab, rather than a pill on a line.
class StitchDivider extends StatelessWidget {
  const StitchDivider(this.label, {super.key, this.icon});
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final narrow = MediaQuery.sizeOf(context).width < 520;
    return Padding(
      padding: EdgeInsets.only(top: narrow ? 36 : 48, bottom: 4),
      child: Semantics(
        header: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            StarGlyph(size: 12, color: c.gold),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                stripTashkeel(label),
                style: TextStyle(
                  fontFamily: AppTheme.displayFont,
                  color: c.text,
                  fontSize: narrow ? 24 : 28,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: Container(height: 1, color: c.rule)),
            if (icon != null) ...[
              const SizedBox(width: 12),
              Icon(icon, size: 18, color: c.textMuted),
            ],
          ],
        ),
      ),
    );
  }
}

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({super.key, this.correct, this.total});
  final int? correct;
  final int? total;

  @override
  Widget build(BuildContext context) {
    if (correct == null || total == null) return const SizedBox.shrink();
    final c = context.colors;
    final isFull = correct == total;
    final fg = isFull ? c.success : c.text;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: isFull ? c.successSoft : c.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: isFull ? c.success.withValues(alpha: 0.5) : c.rule),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(isFull ? Icons.check_rounded : Icons.scoreboard_outlined, size: 15, color: fg),
          const SizedBox(width: 6),
          Text(
            'النتيجة: $correct / $total',
            style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12.5, color: fg, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class SpeakButton extends StatelessWidget {
  const SpeakButton({super.key, required this.onTap, this.size = 32, this.speaking = false});
  final VoidCallback onTap;
  final double size;
  final bool speaking;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: speaking ? 'Henti bacaan' : 'Dengar sebutan',
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: AnimatedContainer(
          duration: AppMotion.of(context, AppMotion.fast),
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: speaking ? c.accent : c.surface,
            border: Border.all(color: speaking ? c.accent : c.rule),
          ),
          child: Icon(
            speaking ? Icons.stop_rounded : Icons.volume_up_outlined,
            size: size * 0.5,
            color: speaking ? c.onAccent : c.accent,
          ),
        ),
      ),
    );
  }
}

/// One entry in a [LessonStepRail]: the section it jumps to, its icon and
/// short label.
class LessonStepItem {
  const LessonStepItem({required this.icon, required this.label, required this.sectionKey});
  final IconData icon;
  final String label;
  final GlobalKey sectionKey;
}

/// Horizontal quick-nav for a lesson's sections — replaces a long vertical
/// stack of same-looking dividers with one scannable row. Tapping a chip
/// scrolls its section into view; [activeIndex] highlights whichever
/// section currently sits at the top of the viewport.
class LessonStepRail extends StatefulWidget {
  const LessonStepRail({
    super.key,
    required this.items,
    required this.activeIndex,
    this.onTapItem,
  });
  final List<LessonStepItem> items;
  final int activeIndex;
  final ValueChanged<int>? onTapItem;

  @override
  State<LessonStepRail> createState() => _LessonStepRailState();
}

class _LessonStepRailState extends State<LessonStepRail> {
  final _chipKeys = <int, GlobalKey>{};

  GlobalKey _keyFor(int i) => _chipKeys.putIfAbsent(i, GlobalKey.new);

  @override
  void didUpdateWidget(covariant LessonStepRail old) {
    super.didUpdateWidget(old);
    // Keep the highlighted chip on screen — on a phone the rail is wider
    // than the viewport, so without this the active step scrolls out of view.
    if (old.activeIndex != widget.activeIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _chipKeys[widget.activeIndex]?.currentContext;
        if (ctx != null && mounted) {
          Scrollable.ensureVisible(
            ctx,
            alignment: 0.5,
            duration: (MediaQuery.maybeDisableAnimationsOf(context) ?? false)
                ? Duration.zero
                : const Duration(milliseconds: 250),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final items = widget.items;
    return SizedBox(
      height: 48,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Builder(
                key: _keyFor(i),
                builder: (context) {
                  final item = items[i];
                  final active = i == widget.activeIndex;
                  return Semantics(
                    button: true,
                    selected: active,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      onTap: () {
                        widget.onTapItem?.call(i);
                        final ctx = item.sectionKey.currentContext;
                        if (ctx != null) {
                          Scrollable.ensureVisible(
                            ctx,
                            duration: AppMotion.of(context, AppMotion.slow),
                            curve: AppMotion.curve,
                            alignment: 0.05,
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 3),
                            AnimatedDefaultTextStyle(
                              duration: AppMotion.of(context, AppMotion.fast),
                              style: TextStyle(
                                fontFamily: AppTheme.uiFont,
                                fontSize: 13.5,
                                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                color: active ? c.text : c.textMuted,
                              ),
                              child: Text(stripTashkeel(item.label)),
                            ),
                            const SizedBox(height: 9),
                            AnimatedContainer(
                              duration: AppMotion.of(context, AppMotion.medium),
                              curve: AppMotion.curve,
                              height: 2,
                              width: active ? 28 : 0,
                              decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(1)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Cycles the app's theme mode (نظام → فاتح → داكن) on tap.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<AppState>().themeMode;
    final (icon, tooltip) = switch (mode) {
      ThemeMode.system => (Icons.brightness_auto_rounded, 'المظهر: تلقائي (النظام)'),
      ThemeMode.light => (Icons.light_mode_rounded, 'المظهر: فاتح'),
      ThemeMode.dark => (Icons.dark_mode_rounded, 'المظهر: داكن'),
    };
    return IconButton(
      tooltip: tooltip,
      icon: Icon(icon, size: 20),
      onPressed: () => context.read<AppState>().cycleThemeMode(),
    );
  }
}

/// Toggles real browser fullscreen (hides the address bar/tabs) — "وضع
/// العارض" for showing a lesson on a classroom projector without any
/// browser chrome distracting the students. No-op on non-web platforms,
/// where there is no browser chrome to hide.
class FullscreenToggleButton extends StatefulWidget {
  const FullscreenToggleButton({super.key});

  @override
  State<FullscreenToggleButton> createState() => _FullscreenToggleButtonState();
}

class _FullscreenToggleButtonState extends State<FullscreenToggleButton> {
  late bool _isFullscreen = fullscreen.isFullscreen;
  StreamSubscription<bool>? _sub;

  @override
  void initState() {
    super.initState();
    // Keeps the icon in sync when the student exits via Esc or the
    // browser's own fullscreen control, not just via this button.
    _sub = fullscreen.fullscreenChanges.listen((v) {
      if (mounted) setState(() => _isFullscreen = v);
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_isFullscreen) {
      await fullscreen.exitFullscreen();
    } else {
      await fullscreen.enterFullscreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!fullscreen.isFullscreenSupported) return const SizedBox.shrink();
    return IconButton(
      tooltip: _isFullscreen ? 'الخروج من وضع العارض' : 'وضع العارض (ملء الشاشة)',
      icon: Icon(_isFullscreen ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded, size: 20),
      onPressed: _toggle,
    );
  }
}
