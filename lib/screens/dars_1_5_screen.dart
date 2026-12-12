import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_5/analyze_card.dart';
import '../widgets/dars_1_5/reading_card.dart';
import '../widgets/dars_1_5/reflection_exit_card.dart';
import '../widgets/dars_1_5/rule_card.dart';
import '../widgets/dars_1_5/speaking_card.dart';
import '../widgets/dars_1_5/think_write_card.dart';
import '../widgets/dars_1_5/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars115Screen extends StatelessWidget {
  const Dars115Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 5,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثانية: الفقه',
      title: 'الدرس الخامس — الصلاة المفروضة',
      hero: _Hero5(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard5()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard5(), RuleCard5()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard5()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard5()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard5()],
        ),
        LessonSection(
          step: 'الفقه والحياة',
          divider: 'الفقه والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard5()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard5(), SelfAssessCard5(), SizedBox(height: 12), DictionaryCard5()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الخامس',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الْخَامِسَ: الصَّلَاةُ المَفْرُوضَةُ',
    );
  }
}

class _Hero5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثانية: الفقه',
      goalLabel: 'أهداف التعلم',
      title: 'الصَّلَاةُ المَفْرُوضَةُ: الأَوْقَاتُ، الأَرْكَانُ، وَالشُّرُوطُ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars115.objectives,
    );
  }
}
