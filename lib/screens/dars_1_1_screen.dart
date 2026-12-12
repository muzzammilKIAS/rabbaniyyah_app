import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars1/fill_card.dart';
import '../widgets/dars1/matching_card.dart';
import '../widgets/dars1/reading_card.dart';
import '../widgets/dars1/rule_card.dart';
import '../widgets/dars1/self_assess_and_dictionary.dart';
import '../widgets/dars1/transform_word_order_card.dart';
import '../widgets/dars1/vocab_card.dart';
import '../widgets/dars1/writing_frames.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars111Screen extends StatelessWidget {
  const Dars111Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 1,
      breadcrumb: 'الفصل الأول ‹ الوحدة الأولى: العقيدة',
      title: 'الدرس الأول — الإيمان بالله',
      hero: _Hero(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard(), RuleCard()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [MatchingCard()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [FillCard()],
        ),
        LessonSection(
          step: 'أكتب وأحول',
          divider: 'أكتب وأحول',
          icon: Icons.swap_horiz_outlined,
          children: [TransformAndWordOrderCard()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeApplyCard()],
        ),
        LessonSection(
          step: 'الإيمان والحياة',
          divider: 'الإيمان والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard(), SelfAssessCard(), SizedBox(height: 12), DictionaryCard()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الأول',
    );
  }
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الأولى: العقيدة الإسلامية',
      goalLabel: 'أهداف التعلم',
      title: 'الإِيمَانُ بِاللهِ تَعَالَى',
      lead: 'في نهاية هذا الدرس، أستطيع بإذن الله تعالى أن:',
      objectives: Dars111.objectives,
      stripObjectiveTashkeel: true,
    );
  }
}
