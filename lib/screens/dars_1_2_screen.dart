import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_2/analyze_card.dart';
import '../widgets/dars_1_2/reading_card.dart';
import '../widgets/dars_1_2/reflection_exit_card.dart';
import '../widgets/dars_1_2/rule_card.dart';
import '../widgets/dars_1_2/speaking_card.dart';
import '../widgets/dars_1_2/think_write_card.dart';
import '../widgets/dars_1_2/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars112Screen extends StatelessWidget {
  const Dars112Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 2,
      breadcrumb: 'الفصل الأول ‹ الوحدة الأولى: العقيدة',
      title: 'الدرس الثاني — الإيمان بالملائكة والكتب والرسل',
      hero: _Hero2(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard2()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard2(), RuleCard2()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard2()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard2()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard2()],
        ),
        LessonSection(
          step: 'العقيدة والحياة',
          divider: 'العقيدة والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard2()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard2(), SelfAssessCard2(), SizedBox(height: 12), DictionaryCard2()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس الثاني',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ الثَّانِي: الْإِيمَانُ بِالْمَلَائِكَةِ وَالْكُتُبِ وَالرُّسُلِ',
    );
  }
}

class _Hero2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الأولى: العقيدة',
      goalLabel: 'أهداف التعلم',
      title: 'الْإِيمَانُ بِالْمَلَائِكَةِ وَالْكُتُبِ وَالرُّسُلِ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars112.objectives,
    );
  }
}
