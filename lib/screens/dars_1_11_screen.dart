import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_11/analyze_card.dart';
import '../widgets/dars_1_11/reading_card.dart';
import '../widgets/dars_1_11/reflection_exit_card.dart';
import '../widgets/dars_1_11/rule_card.dart';
import '../widgets/dars_1_11/speaking_card.dart';
import '../widgets/dars_1_11/think_write_card.dart';
import '../widgets/dars_1_11/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars1111Screen extends StatelessWidget {
  const Dars1111Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 11,
      breadcrumb: 'الفصل الأول ‹ الوحدة الرابعة: السيرة',
      title: 'الدرس الحادي عشر — الإسراء والمعراج والهجرة',
      hero: _Hero11(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard11()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard11(), RuleCard11()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard11()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard11()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard11()],
        ),
        LessonSection(
          step: 'السيرة والحياة',
          divider: 'السيرة والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard11()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard11(), SelfAssessCard11(), SizedBox(height: 12), DictionaryCard11()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الحادي عشر',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الْحَادِيَ عَشَرَ: الْإِسْرَاءُ وَالْمِعْرَاجُ وَالْهِجْرَةُ',
    );
  }
}

class _Hero11 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الرابعة: السيرة',
      goalLabel: 'أهداف التعلم',
      title: 'الْإِسْرَاءُ وَالْمِعْرَاجُ وَالْهِجْرَةُ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars1111.objectives,
    );
  }
}
