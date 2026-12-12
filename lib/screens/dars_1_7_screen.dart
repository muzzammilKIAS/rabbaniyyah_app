import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_7/analyze_card.dart';
import '../widgets/dars_1_7/reading_card.dart';
import '../widgets/dars_1_7/reflection_exit_card.dart';
import '../widgets/dars_1_7/rule_card.dart';
import '../widgets/dars_1_7/speaking_card.dart';
import '../widgets/dars_1_7/think_write_card.dart';
import '../widgets/dars_1_7/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars117Screen extends StatelessWidget {
  const Dars117Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 7,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثالثة: الأخلاق',
      title: 'الدرس السابع — صفات الرسول',
      hero: _Hero7(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard7()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard7(), RuleCard7()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard7()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard7()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard7()],
        ),
        LessonSection(
          step: 'الأخلاق والحياة',
          divider: 'الأخلاق والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard7()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard7(), SelfAssessCard7(), SizedBox(height: 12), DictionaryCard7()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس السابع',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ السَّابِعَ: صِفَاتُ الرَّسُولِ',
    );
  }
}

class _Hero7 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثالثة: الأخلاق',
      goalLabel: 'أهداف التعلم',
      title: 'صِفَاتُ الرَّسُولِ: الصِّدْقُ، الْأَمَانَةُ، التَّبْلِيغُ، الْفَطَانَةُ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars117.objectives,
    );
  }
}
