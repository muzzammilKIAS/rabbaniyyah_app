import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_12/analyze_card.dart';
import '../widgets/dars_1_12/reading_card.dart';
import '../widgets/dars_1_12/reflection_exit_card.dart';
import '../widgets/dars_1_12/rule_card.dart';
import '../widgets/dars_1_12/speaking_card.dart';
import '../widgets/dars_1_12/think_write_card.dart';
import '../widgets/dars_1_12/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars1112Screen extends StatelessWidget {
  const Dars1112Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 12,
      breadcrumb: 'الفصل الأول ‹ الوحدة الرابعة: السيرة',
      title: 'الدرس الثاني عشر — الصحابة المختارون وإسهاماتهم',
      hero: _Hero12(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard12()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard12(), RuleCard12()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard12()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard12()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard12()],
        ),
        LessonSection(
          step: 'السيرة والحياة',
          divider: 'السيرة والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard12()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard12(), SelfAssessCard12(), SizedBox(height: 12), DictionaryCard12()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الثاني عشر',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الثَّانِيَ عَشَرَ: الصَّحَابَةُ الْمُخْتَارُونَ وَإِسْهَامَاتُهُمْ',
    );
  }
}

class _Hero12 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الرابعة: السيرة',
      goalLabel: 'أهداف التعلم',
      title: 'الصَّحَابَةُ الْمُخْتَارُونَ وَإِسْهَامَاتُهُمْ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars1112.objectives,
    );
  }
}
