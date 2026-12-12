import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_10/analyze_card.dart';
import '../widgets/dars_1_10/reading_card.dart';
import '../widgets/dars_1_10/reflection_exit_card.dart';
import '../widgets/dars_1_10/rule_card.dart';
import '../widgets/dars_1_10/speaking_card.dart';
import '../widgets/dars_1_10/think_write_card.dart';
import '../widgets/dars_1_10/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars1110Screen extends StatelessWidget {
  const Dars1110Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 10,
      breadcrumb: 'الفصل الأول ‹ الوحدة الرابعة: السيرة',
      title: 'الدرس العاشر — مولد النبي وحياته الأولى',
      hero: _Hero10(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard10()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard10(), RuleCard10()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard10()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard10()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard10()],
        ),
        LessonSection(
          step: 'السيرة والحياة',
          divider: 'السيرة والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard10()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard10(), SelfAssessCard10(), SizedBox(height: 12), DictionaryCard10()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس العاشر',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الْعَاشِرَ: مَوْلِدُ النَّبِيِّ وَحَيَاتُهُ الْأُولَى',
    );
  }
}

class _Hero10 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الرابعة: السيرة',
      goalLabel: 'أهداف التعلم',
      title: 'مَوْلِدُ النَّبِيِّ وَحَيَاتُهُ الأُولَى',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars1110.objectives,
    );
  }
}
