import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_3/analyze_card.dart';
import '../widgets/dars_1_3/reading_card.dart';
import '../widgets/dars_1_3/reflection_exit_card.dart';
import '../widgets/dars_1_3/rule_card.dart';
import '../widgets/dars_1_3/speaking_card.dart';
import '../widgets/dars_1_3/think_write_card.dart';
import '../widgets/dars_1_3/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars113Screen extends StatelessWidget {
  const Dars113Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 3,
      breadcrumb: 'الفصل الأول ‹ الوحدة الأولى: العقيدة',
      title: 'الدرس الثالث — الإيمان باليوم الآخر والقضاء والقدر',
      hero: _Hero3(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard3()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard3(), RuleCard3()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard3()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard3()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard3()],
        ),
        LessonSection(
          step: 'العقيدة والحياة',
          divider: 'العقيدة والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard3()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard3(), SelfAssessCard3(), SizedBox(height: 12), DictionaryCard3()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الثالث',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الثَّالِثَ: الْإِيمَانُ بِالْيَوْمِ الْآخِرِ وَالْقَضَاءِ وَالْقَدَرِ',
    );
  }
}

class _Hero3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الأولى: العقيدة',
      goalLabel: 'أهداف التعلم',
      title: 'الْإِيمَانُ بِالْيَوْمِ الآخِرِ وَالْقَضَاءِ وَالْقَدَرِ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars113.objectives,
    );
  }
}
