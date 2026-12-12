import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_4/analyze_card.dart';
import '../widgets/dars_1_4/reading_card.dart';
import '../widgets/dars_1_4/reflection_exit_card.dart';
import '../widgets/dars_1_4/rule_card.dart';
import '../widgets/dars_1_4/speaking_card.dart';
import '../widgets/dars_1_4/think_write_card.dart';
import '../widgets/dars_1_4/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars114Screen extends StatelessWidget {
  const Dars114Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 4,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثانية: الفقه',
      title: 'الدرس الرابع — الطهارة: الوضوء والغسل',
      hero: _Hero4(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard4()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard4(), RuleCard4()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard4()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard4()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard4()],
        ),
        LessonSection(
          step: 'الفقه والحياة',
          divider: 'الفقه والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard4()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard4(), SelfAssessCard4(), SizedBox(height: 12), DictionaryCard4()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الرابع',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الرَّابِعَ: الطَّهَارَةُ — الوُضُوءُ وَالغُسْلُ',
    );
  }
}

class _Hero4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثانية: الفقه',
      goalLabel: 'أهداف التعلم',
      title: 'الطَّهَارَةُ: الوُضُوءُ وَالغُسْلُ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars114.objectives,
    );
  }
}
