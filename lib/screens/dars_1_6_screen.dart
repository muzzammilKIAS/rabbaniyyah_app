import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_6/analyze_card.dart';
import '../widgets/dars_1_6/reading_card.dart';
import '../widgets/dars_1_6/reflection_exit_card.dart';
import '../widgets/dars_1_6/rule_card.dart';
import '../widgets/dars_1_6/speaking_card.dart';
import '../widgets/dars_1_6/think_write_card.dart';
import '../widgets/dars_1_6/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars116Screen extends StatelessWidget {
  const Dars116Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 6,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثانية: الفقه',
      title: 'الدرس السادس — صيام رمضان',
      hero: _Hero6(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard6()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard6(), RuleCard6()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard6()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard6()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard6()],
        ),
        LessonSection(
          step: 'الفقه والحياة',
          divider: 'الفقه والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard6()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard6(), SelfAssessCard6(), SizedBox(height: 12), DictionaryCard6()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس السادس',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ السَّادِسَ: صِيَامُ رَمَضَانَ',
    );
  }
}

class _Hero6 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثانية: الفقه',
      goalLabel: 'أهداف التعلم',
      title: 'صِيَامُ رَمَضَانَ: الشُّرُوطُ، الأَرْكَانُ، وَالمُبْطِلَاتُ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars116.objectives,
    );
  }
}
