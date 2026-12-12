import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Shared radii — three steps only, so every corner in the app belongs to
/// the same family.
class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
}

/// Shared motion — one easing curve and three durations for the whole app.
class AppMotion {
  static const Curve curve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Duration fast = Duration(milliseconds: 160);
  static const Duration medium = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 520);

  /// [d], or zero when the user has asked the system for reduced motion.
  static Duration of(BuildContext context, Duration d) =>
      (MediaQuery.maybeDisableAnimationsOf(context) ?? false) ? Duration.zero : d;
}

class AppTheme {
  /// Kandungan silibus sebenar — teks bacaan, kosa kata, kaedah nahu,
  /// petikan latihan, semakan objektif pembelajaran (Amiri Naskh rasmi).
  static const arabicFont = 'Amiri';
  static const quranFont = 'AmiriQuran';

  /// Tajuk besar halaman (masthead, tajuk dars, tajuk bahagian): Amiri
  /// tebal — Naskh klasik memberi rupa kitab, bukan rupa papan pemuka.
  static const displayFont = 'Amiri';

  /// Kotak/kad, butang, lencana, rel navigasi, dan elemen UI utama (Tajawal).
  static const uiFont = 'Tajawal';
  static const headingFont = 'Tajawal';

  /// Arahan latihan, panduan, petunjuk teks, dan nota bimbingan (Amiri).
  static const instructionFont = 'Amiri';

  static ThemeData _build(AppColors c, Brightness brightness) {
    final base = brightness == Brightness.dark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.accent,
      onPrimary: c.onAccent,
      primaryContainer: c.accentSoft,
      onPrimaryContainer: c.accentStrong,
      secondary: c.gold,
      onSecondary: c.onAccent,
      secondaryContainer: c.goldSoft,
      onSecondaryContainer: c.text,
      tertiary: c.accent2,
      onTertiary: c.onAccent,
      error: c.danger,
      onError: c.onAccent,
      errorContainer: c.dangerSoft,
      onErrorContainer: c.danger,
      surface: c.surface,
      onSurface: c.text,
      onSurfaceVariant: c.textMuted,
      surfaceContainerLowest: c.surface,
      surfaceContainerLow: c.surface,
      surfaceContainer: c.surface,
      surfaceContainerHigh: c.surface,
      surfaceContainerHighest: c.surface2,
      outline: c.rule,
      outlineVariant: c.border,
      shadow: const Color(0x33000000),
      scrim: const Color(0x66000000),
      inverseSurface: c.text,
      onInverseSurface: c.bg,
      inversePrimary: c.accentSoft,
      surfaceTint: Colors.transparent,
    );

    const ui = TextStyle(fontFamily: uiFont);
    final shapeSm = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm));
    final shapeMd = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md));
    final shapeLg = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg));

    return base.copyWith(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bg,
      canvasColor: c.bg,
      cardColor: c.surface,
      dividerColor: c.border,
      hoverColor: c.text.withValues(alpha: 0.04),
      highlightColor: c.text.withValues(alpha: 0.05),
      focusColor: c.accent.withValues(alpha: 0.14),
      splashColor: c.accent.withValues(alpha: 0.08),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _FadeThroughTransitionsBuilder(),
          TargetPlatform.iOS: _FadeThroughTransitionsBuilder(),
          TargetPlatform.macOS: _FadeThroughTransitionsBuilder(),
          TargetPlatform.windows: _FadeThroughTransitionsBuilder(),
          TargetPlatform.linux: _FadeThroughTransitionsBuilder(),
          TargetPlatform.fuchsia: _FadeThroughTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: c.text,
        iconTheme: IconThemeData(color: c.text, size: 21),
        actionsIconTheme: IconThemeData(color: c.textMuted, size: 21),
        shape: Border(bottom: BorderSide(color: c.border)),
        titleTextStyle: TextStyle(fontFamily: headingFont, fontWeight: FontWeight.w700, fontSize: 17, color: c.text),
      ),
      // Tipografi rasmi mengikut hierarki:
      // - Amiri tebal: tajuk besar (masthead, tajuk dars, tajuk bahagian).
      // - Tajawal: kotak/kad, butang, navigasi & elemen UI utama.
      // - Amiri: arahan latihan, panduan, bimbingan serta semua kandungan silibus & pembelajaran.
      textTheme: base.textTheme.apply(bodyColor: c.text, displayColor: c.text, fontFamily: uiFont),
      iconTheme: IconThemeData(color: c.textMuted, size: 20),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: c.textMuted,
          hoverColor: c.text.withValues(alpha: 0.05),
          highlightColor: c.text.withValues(alpha: 0.08),
          shape: shapeMd,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return c.accent;
          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(c.onAccent),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: BorderSide(color: c.rule, width: 1.5),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? c.accent : c.rule,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? c.onAccent : c.textMuted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? c.accent : c.surface2,
        ),
        trackOutlineColor: WidgetStatePropertyAll(c.border),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          disabledBackgroundColor: c.surface2,
          disabledForegroundColor: c.textMuted,
          elevation: 0,
          shadowColor: Colors.transparent,
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          shape: shapeMd,
          textStyle: ui.copyWith(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          shape: shapeMd,
          textStyle: ui.copyWith(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.text,
          side: BorderSide(color: c.rule),
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: shapeMd,
          textStyle: ui.copyWith(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.accent,
          shape: shapeSm,
          textStyle: ui.copyWith(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.surface,
        foregroundColor: c.accent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: c.rule),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.text,
        disabledColor: c.surface2,
        checkmarkColor: c.bg,
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(color: states.contains(WidgetState.selected) ? c.text : c.rule),
        ),
        labelStyle: TextStyle(fontFamily: uiFont, fontSize: 13, fontWeight: FontWeight.w600, color: c.text),
        secondaryLabelStyle: TextStyle(fontFamily: uiFont, fontSize: 13, fontWeight: FontWeight.w600, color: c.bg),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        shape: const StadiumBorder(),
        showCheckmark: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: c.border),
        ),
        titleTextStyle: ui.copyWith(fontSize: 19, fontWeight: FontWeight.w700, color: c.text),
        contentTextStyle: ui.copyWith(fontSize: 14.5, height: 1.6, color: c.textMuted),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: c.surface,
        showDragHandle: true,
        dragHandleColor: c.rule,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shadowColor: const Color(0x22000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: c.border),
        ),
        textStyle: ui.copyWith(fontSize: 14, color: c.text),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: c.textMuted,
        textColor: c.text,
        titleTextStyle: ui.copyWith(fontSize: 14.5, fontWeight: FontWeight.w600, color: c.text),
        subtitleTextStyle: ui.copyWith(fontSize: 12.5, color: c.textMuted),
        shape: shapeMd,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: c.text, borderRadius: BorderRadius.circular(AppRadius.sm)),
        textStyle: ui.copyWith(fontSize: 12.5, color: c.bg, fontWeight: FontWeight.w500),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        waitDuration: const Duration(milliseconds: 400),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.text,
        contentTextStyle: ui.copyWith(color: c.bg, fontSize: 14),
        actionTextColor: c.accentSoft,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: shapeMd,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.accent,
        linearTrackColor: c.border,
        circularTrackColor: c.border,
        linearMinHeight: 4,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.accent,
        inactiveTrackColor: c.border,
        thumbColor: c.accent,
        overlayColor: c.accent.withValues(alpha: 0.12),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(shapeSm),
          side: WidgetStatePropertyAll(BorderSide(color: c.rule)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? c.text : Colors.transparent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? c.bg : c.text,
          ),
          textStyle: WidgetStatePropertyAll(ui.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(c.rule),
        thickness: const WidgetStatePropertyAll(6),
        radius: const Radius.circular(3),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withValues(alpha: 0.22),
        selectionHandleColor: c.accent,
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: c.border),
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: shapeLg,
        collapsedShape: shapeLg,
        iconColor: c.accent,
        collapsedIconColor: c.textMuted,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: TextStyle(fontFamily: instructionFont, fontSize: 15, color: c.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.rule),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.rule),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.accent, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: c.danger),
        ),
      ),
      extensions: [AppColorsExtension(c)],
    );
  }

  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);
}

/// Page change: the incoming page fades in and settles from 98.5% scale — quiet, the same on every platform, and
/// instant when the user has asked for reduced motion.
class _FadeThroughTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeThroughTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 360);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    // Only the incoming page moves: fading the outgoing one too would let
    // the empty window show through mid-transition.
    final enter = CurvedAnimation(parent: animation, curve: AppMotion.curve);
    return FadeTransition(
      opacity: enter,
      child: ScaleTransition(scale: Tween<double>(begin: 0.985, end: 1).animate(enter), child: child),
    );
  }
}
