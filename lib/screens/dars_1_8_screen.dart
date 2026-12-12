import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_8/analyze_card.dart';
import '../widgets/dars_1_8/reading_card.dart';
import '../widgets/dars_1_8/reflection_exit_card.dart';
import '../widgets/dars_1_8/rule_card.dart';
import '../widgets/dars_1_8/speaking_card.dart';
import '../widgets/dars_1_8/think_write_card.dart';
import '../widgets/dars_1_8/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars118Screen extends StatelessWidget {
  const Dars118Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 8,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثالثة: الأخلاق',
      title: 'الدرس الثامن — الأخلاق مع الله ورسوله',
      hero: _Hero8(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard8()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard8(), RuleCard8()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard8()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard8()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard8()],
        ),
        LessonSection(
          step: 'الأخلاق والحياة',
          divider: 'الأخلاق والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard8()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard8(), SelfAssessCard8(), SizedBox(height: 12), DictionaryCard8()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الثامن',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الثَّامِنَ: الْأَخْلَاقُ مَعَ اللهِ وَرَسُولِهِ',
    );
  }
}

class _Hero8 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثالثة: الأخلاق',
      goalLabel: 'أهداف التعلم',
      title: 'الأَخْلَاقُ مَعَ اللهِ وَرَسُولِهِ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars118.objectives,
    );
  }
}
