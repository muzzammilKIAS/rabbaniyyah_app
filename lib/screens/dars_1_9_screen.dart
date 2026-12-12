import 'package:flutter/material.dart';
import '../data/curriculum.dart';
import '../widgets/dars_1_9/analyze_card.dart';
import '../widgets/dars_1_9/reading_card.dart';
import '../widgets/dars_1_9/reflection_exit_card.dart';
import '../widgets/dars_1_9/rule_card.dart';
import '../widgets/dars_1_9/speaking_card.dart';
import '../widgets/dars_1_9/think_write_card.dart';
import '../widgets/dars_1_9/vocab_card.dart';
import '../widgets/lesson/lesson_hero.dart';
import '../widgets/lesson/lesson_shell.dart';

class Dars119Screen extends StatelessWidget {
  const Dars119Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonShell(
      lesson: 9,
      breadcrumb: 'الفصل الأول ‹ الوحدة الثالثة: الأخلاق',
      title: 'الدرس التاسع — الأخلاق في الأسرة والمجتمع',
      hero: _Hero9(),
      sections: const [
        LessonSection(
          step: 'أقرأ وأفهم',
          divider: 'أقرأ وأفهم',
          icon: Icons.menu_book_outlined,
          children: [ReadingCard9()],
        ),
        LessonSection(
          step: 'كلمات وقاعدة',
          divider: 'جدول الكلمات والقاعدة',
          icon: Icons.view_list_outlined,
          children: [VocabCard9(), RuleCard9()],
        ),
        LessonSection(
          step: 'أتكلم',
          divider: 'أتكلم باللغة العربية',
          icon: Icons.forum_outlined,
          children: [SpeakingCard9()],
        ),
        LessonSection(
          step: 'أفكر وأكتب',
          divider: 'أفكر وأكتب',
          icon: Icons.edit_note_outlined,
          children: [ThinkWriteCard9()],
        ),
        LessonSection(
          step: 'أحلل وأطبق',
          divider: 'أحلل وأطبق',
          icon: Icons.groups_outlined,
          children: [AnalyzeCard9()],
        ),
        LessonSection(
          step: 'الأخلاق والحياة',
          divider: 'الأخلاق والحياة',
          icon: Icons.favorite_border,
          children: [ReflectionCard9()],
        ),
        LessonSection(
          step: 'الخاتمة',
          divider: 'الخاتمة',
          icon: Icons.flag_outlined,
          children: [ExitTicketCard9(), SelfAssessCard9(), SizedBox(height: 12), DictionaryCard9()],
        ),
      ],
      closingTitle: 'بحمد الله وتوفيقه تم الدرس التاسع',
      celebrationTitle: 'أَحْسَنْتَ! 🎉',
      celebrationMessage: 'أَتْمَمْتَ الدَّرْسَ التَّاسِعَ: الْأَخْلَاقُ فِي الْأُسْرَةِ وَالْمُجْتَمَعِ',
    );
  }
}

class _Hero9 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LessonHero(
      unitLabel: 'الوحدة الثالثة: الأخلاق',
      goalLabel: 'أهداف التعلم',
      title: 'الأَخْلَاقُ فِي الأُسْرَةِ وَالمُجْتَمَعِ',
      lead: 'فِي نِهَايَةِ الدَّرْسِ، أَسْتَطِيعُ إِنْ شَاءَ اللهُ أَنْ:',
      objectives: Dars119.objectives,
    );
  }
}
