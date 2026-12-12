import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../utils/arabic_text.dart';
import '../atmosphere.dart';

/// Opening of every lesson page, shared by all twelve lessons: the unit as
/// a small gold line, the lesson title set large in Amiri, a short rule,
/// and the learning objectives as a ruled list — a title page, not a card.
///
/// The text itself (unit, title, lead line, objectives) is still owned by
/// each lesson screen and passed in unchanged.
class LessonHero extends StatelessWidget {
  const LessonHero({
    super.key,
    required this.unitLabel,
    required this.goalLabel,
    required this.title,
    required this.lead,
    required this.objectives,
    this.stripObjectiveTashkeel = false,
  });

  final String unitLabel;
  final String goalLabel;
  final String title;
  final String lead;

  /// (marker, text) pairs from the syllabus. The marker is a skill emoji in
  /// the source data; it is drawn here as a matching line icon.
  final List<(String, String)> objectives;
  final bool stripObjectiveTashkeel;

  static IconData _skillIcon(String marker) => switch (marker) {
    '📢' => Icons.graphic_eq_rounded, // nutq — pronunciation
    '🗣️' => Icons.menu_book_outlined, // qira'ah — reading
    '✍️' => Icons.edit_outlined, // kitabah — writing
    '👥' => Icons.forum_outlined, // ta'bir — expressing with others
    _ => Icons.circle_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final width = MediaQuery.sizeOf(context).width;
    final narrow = width < 560;
    final titleSize = narrow ? 34.0 : (width < 900 ? 42.0 : 48.0);

    return Padding(
      padding: EdgeInsets.only(top: narrow ? 18 : 32, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StarGlyph(size: 10, color: c.gold),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  unitLabel,
                  style: TextStyle(
                    fontFamily: AppTheme.uiFont,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.gold,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: narrow ? 10 : 14),
          Semantics(
            header: true,
            child: Text(
              title,
              style: TextStyle(
                fontFamily: AppTheme.displayFont,
                fontWeight: FontWeight.w700,
                fontSize: titleSize,
                height: 1.45,
                color: c.text,
              ),
            ),
          ),
          SizedBox(height: narrow ? 14 : 18),
          Container(width: 56, height: 2, color: c.gold),
          SizedBox(height: narrow ? 22 : 28),
          Container(
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: c.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(narrow ? 18 : 24, 18, narrow ? 18 : 24, 14),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      Text(
                        lead,
                        style: TextStyle(
                          fontFamily: AppTheme.instructionFont,
                          fontSize: 18,
                          height: 1.6,
                          color: c.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        goalLabel,
                        style: TextStyle(
                          fontFamily: AppTheme.uiFont,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: c.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                for (var i = 0; i < objectives.length; i++) ...[
                  Divider(height: 1, color: c.border),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: narrow ? 18 : 24, vertical: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 26,
                          child: Text(
                            toArabicNumerals(i + 1),
                            style: TextStyle(
                              fontFamily: AppTheme.displayFont,
                              fontSize: 20,
                              height: 1.35,
                              fontWeight: FontWeight.w700,
                              color: c.gold,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            stripObjectiveTashkeel ? stripTashkeel(objectives[i].$2) : objectives[i].$2,
                            style: TextStyle(
                              fontFamily: AppTheme.instructionFont,
                              fontSize: 17.5,
                              height: 1.65,
                              color: c.text,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Icon(_skillIcon(objectives[i].$1), size: 19, color: c.textMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
