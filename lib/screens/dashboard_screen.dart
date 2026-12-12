import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/lesson_catalog.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/arabic_text.dart';
import '../utils/fullscreen.dart' as fullscreen;
import '../widgets/atmosphere.dart';
import '../widgets/common.dart';
import '../utils/lesson_router.dart';
import '../widgets/game_banner.dart';
import 'semester1_screen.dart';

class _SemesterInfo {
  final int n;
  final String title;
  final String meta;
  final String unitsPreview;
  final bool enabled;
  const _SemesterInfo(this.n, this.title, this.meta, this.unitsPreview, this.enabled);
}

const _semesters = [
  _SemesterInfo(1, 'اللغة العربية الربانية ١', '٤ وحدات · ١٢ درسا', 'العقيدة · الفقه · الأخلاق · السيرة', true),
  _SemesterInfo(2, 'اللغة العربية الربانية ٢', 'قيد الإعداد', 'النحو التطبيقي · البلاغة والبيان', false),
  _SemesterInfo(3, 'اللغة العربية الربانية ٣', 'قيد الإعداد', 'القراءة الموسعة · التعبير والإنشاء', false),
];

String _greetingByTime() {
  final h = DateTime.now().hour;
  if (h >= 5 && h < 12) return 'صباح الخير والبركة';
  if (h >= 12 && h < 15) return 'طاب يومك وظهرك';
  if (h >= 15 && h < 19) return 'طاب مساؤك بالخير';
  return 'مساء الخير والسرور';
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: PageBackdrop(
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final wide = width >= 880;
                final hpad = width >= 1200 ? 64.0 : (width >= 700 ? 36.0 : 20.0);
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(hpad, 8, hpad, 40),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1120),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Staggered(controller: _entrance, start: 0, end: 0.4, child: const _TopNavBar()),
                          SizedBox(height: wide ? 56 : 32),
                          Staggered(controller: _entrance, start: 0.08, end: 0.55, child: const _HeroBanner()),
                          SizedBox(height: wide ? 48 : 32),
                          Staggered(controller: _entrance, start: 0.16, end: 0.65, child: const _StatsRow()),
                          const SizedBox(height: 28),
                          Staggered(controller: _entrance, start: 0.2, end: 0.7, child: const GameBanner()),
                          SizedBox(height: wide ? 64 : 44),
                          Staggered(
                            controller: _entrance,
                            start: 0.24,
                            end: 0.85,
                            child: wide
                                ? const Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(flex: 3, child: _SemesterContents()),
                                      SizedBox(width: 48),
                                      Expanded(flex: 2, child: _DailyQuoteCard()),
                                    ],
                                  )
                                : const Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [_DailyQuoteCard(), SizedBox(height: 44), _SemesterContents()],
                                  ),
                          ),
                          const SizedBox(height: 56),
                          Staggered(controller: _entrance, start: 0.34, end: 0.9, child: const _CopyrightFooter()),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Small square icon button with a hairline ring, used in the masthead.
class _MastheadButton extends StatelessWidget {
  const _MastheadButton({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      margin: const EdgeInsetsDirectional.only(start: 6),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.border)),
      child: IconTheme.merge(data: IconThemeData(color: c.text, size: 20), child: child),
    );
  }
}

class _CopyrightFooter extends StatelessWidget {
  const _CopyrightFooter();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final year = DateTime.now().year;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          Container(width: 40, height: 1, color: c.border, margin: const EdgeInsets.only(bottom: 14)),
          Text(
            'روحيدي هابيل  |  محمد أبا الخير  |  أحمد مزمل نجيب  |  سعيد رمضان شكري  |  محمد إخوان يوسف',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.uiFont,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: c.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'كلية الدراسات الإسلامية واللغة العربية — كياس',
            textAlign: TextAlign.center,
            style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 11, color: c.textMuted),
          ),
          const SizedBox(height: 4),
          Text(
            '© $year جميع الحقوق محفوظة',
            textAlign: TextAlign.center,
            style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 10.5, color: c.textMuted.withValues(alpha: 0.75)),
          ),
          const SizedBox(height: 12),
          const _ProgressHousekeeping(),
        ],
      ),
    );
  }
}

/// Deliberately low-key: a storage notice (only when localStorage is
/// blocked) and a small "reset all progress" link behind a confirmation.
class _ProgressHousekeeping extends StatelessWidget {
  const _ProgressHousekeeping();

  Future<void> _confirm(BuildContext context) async {
    final app = context.read<AppState>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tetapkan semula semua kemajuan?'),
        content: const Text(
          'Semua jawapan, penilaian kendiri, markah latihan, XP, tanda selesai dan tanda ulang kaji '
          'bagi 12 pelajaran akan dipadam daripada pelayar ini. Tindakan ini tidak boleh dibatalkan.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: ctx.colors.danger),
            child: const Text('Ya, padam semua'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await app.resetAllProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kemajuan telah ditetapkan semula.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final persistent = context.select<AppState, bool>((s) => s.storageIsPersistent);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          if (!persistent)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                'Storan pelayar disekat — kemajuan hanya disimpan untuk sesi ini.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: c.accent2),
              ),
            ),
          TextButton.icon(
            onPressed: () => _confirm(context),
            icon: Icon(Icons.restart_alt_rounded, size: 15, color: c.textMuted),
            label: Text('Tetapkan semula kemajuan', style: TextStyle(fontSize: 11.5, color: c.textMuted)),
          ),
        ],
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  const _TopNavBar();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final narrow = MediaQuery.sizeOf(context).width < 480;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.rule))),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/images/rabbani_mark.png', width: 40, height: 40, fit: BoxFit.cover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'اللغة العربية الربانية',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: AppTheme.displayFont,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          height: 1.3,
                          color: c.text,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: c.goldBorder),
                      ),
                      child: Text(
                        'KIAS',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: c.gold, letterSpacing: 1.4),
                      ),
                    ),
                  ],
                ),
                if (!narrow)
                  Text(
                    'كلية السلطان إسماعيل فترا الجامعية الإسلامية العالمية — منصة التعلم التفاعلي',
                    style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12, color: c.textMuted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          _MastheadButton(
            child: IconButton(
              tooltip: 'Cari pelajaran atau perkataan',
              icon: const Icon(Icons.search_rounded),
              onPressed: () => openSearch(context),
            ),
          ),
          // Projector fullscreen is a desktop/classroom tool — drop it on
          // phones so the brand title keeps its room.
          if (!narrow && fullscreen.isFullscreenSupported) const _MastheadButton(child: FullscreenToggleButton()),
          const _MastheadButton(child: ThemeToggleButton()),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final app = context.watch<AppState>();
    // Resume where the student left off; before any visit, lesson 1.
    final resume = lessonByN(app.lastLesson ?? 1) ?? kLessons.first;
    final progress = app.lessonProgress(resume.n);
    final percent = (progress * 100).round();
    final resumeLabel = resume.n == 1
        ? 'الدرس ١: الإيمان بالله'
        : 'الدرس ${toArabicNumerals(resume.n)}: ${stripTashkeel(resume.title)}';

    return LayoutBuilder(
      builder: (context, box) {
        final wide = box.maxWidth >= 760;
        final titleSize = box.maxWidth >= 1000 ? 50.0 : (wide ? 42.0 : 32.0);

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const StarGlyph(size: 11),
                const SizedBox(width: 10),
                Text(
                  _greetingByTime(),
                  style: TextStyle(
                    fontFamily: AppTheme.uiFont,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.gold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'مرحبا بك في رحاب اللغة العربية الربانية',
              style: TextStyle(
                fontFamily: AppTheme.displayFont,
                fontWeight: FontWeight.w700,
                fontSize: titleSize,
                color: c.text,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Container(width: 56, height: 2, color: c.gold),
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(
                'منهج تعليمي معاصر يجمع بين فقه اللغة وترسيخ العقيدة والقيم الإسلامية الرفيعة.',
                style: TextStyle(
                  fontFamily: AppTheme.displayFont,
                  fontSize: wide ? 19 : 17,
                  color: c.textMuted,
                  height: 1.8,
                ),
              ),
            ),
          ],
        );

        final resumeCard = Container(
          padding: EdgeInsets.all(wide ? 28 : 22),
          decoration: BoxDecoration(color: c.ink, borderRadius: BorderRadius.circular(AppRadius.lg)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.bookmark_rounded, size: 16, color: c.gold),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'الدرس الجاري',
                      style: TextStyle(
                        fontFamily: AppTheme.uiFont,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: c.onInk.withValues(alpha: 0.72),
                      ),
                    ),
                  ),
                  Text(
                    '٪$percent',
                    style: TextStyle(fontFamily: AppTheme.uiFont, fontWeight: FontWeight.w800, fontSize: 13, color: c.gold),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                resumeLabel,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppTheme.displayFont,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  height: 1.5,
                  color: c.onInk,
                ),
              ),
              const SizedBox(height: 18),
              _ThinProgress(value: progress, color: c.gold, track: c.onInk.withValues(alpha: 0.16)),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => openLesson(context, resume.n),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('واصل التعلم الآن'),
                  style: FilledButton.styleFrom(
                    backgroundColor: c.onInk,
                    foregroundColor: c.ink,
                    minimumSize: const Size.fromHeight(50),
                    textStyle: const TextStyle(fontFamily: AppTheme.uiFont, fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        );

        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 6, child: content),
              const SizedBox(width: 56),
              Expanded(flex: 4, child: resumeCard),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [content, const SizedBox(height: 28), resumeCard],
        );
      },
    );
  }
}

/// A 3px progress line; a small stub shows even at 0 so the track reads.
class _ThinProgress extends StatelessWidget {
  const _ThinProgress({required this.value, required this.color, required this.track});
  final double value;
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    return Semantics(
      value: '${(v * 100).round()}%',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: v > 0 ? v : 0.03),
        duration: AppMotion.of(context, AppMotion.slow),
        curve: AppMotion.curve,
        builder: (context, t, _) => ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: SizedBox(
            height: 3,
            child: Stack(
              children: [
                Positioned.fill(child: ColoredBox(color: track)),
                FractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: t,
                  child: ColoredBox(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final app = context.watch<AppState>();
    final percent = (app.overallProgress * 100).round();

    final items = [
      _StatTile(
        icon: Icons.menu_book_outlined,
        title: '٤ وحدات تعليمية',
        subtitle: '١٢ درسا في الفصل الأول',
      ),
      _StatTile(
        icon: Icons.bolt_outlined,
        title: '${app.xp} XP',
        subtitle:
            'Latihan: ${app.totalExercisesDone} / ${app.totalExercises} · Selesai: ${app.completedCount} / ${kLessons.length}',
      ),
      _StatTile(
        icon: Icons.star_border_rounded,
        title: '٪$percent الإنجاز العام',
        subtitle: percent > 0 ? 'تقدم رائع، واصل!' : 'ابدأ درسك اليوم',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 680;
        final rule = BorderSide(color: c.rule);
        return Container(
          decoration: BoxDecoration(border: Border(top: rule, bottom: rule)),
          child: wide
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) VerticalDivider(width: 1, thickness: 1, color: c.rule, indent: 18, endIndent: 18),
                        Expanded(child: items[i]),
                      ],
                    ],
                  ),
                )
              : Column(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) Divider(height: 1, thickness: 1, color: c.rule),
                      items[i],
                    ],
                  ],
                ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Icon(icon, color: c.gold, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppTheme.displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    height: 1.4,
                    color: c.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12.5, color: c.textMuted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyQuoteCard extends StatefulWidget {
  const _DailyQuoteCard();

  @override
  State<_DailyQuoteCard> createState() => _DailyQuoteCardState();
}

class _DailyQuoteCardState extends State<_DailyQuoteCard> {
  // سورة طه، الآية ١١٤ — matches the ayah text and reference shown below.
  static const _surah = 20;
  static const _ayah = 114;

  bool _playing = false;

  Future<void> _toggle() async {
    final quran = context.read<AppState>().quranAudio;
    if (_playing) {
      await quran.stop();
      if (mounted) setState(() => _playing = false);
      return;
    }
    setState(() => _playing = true);
    final ok = await quran.playAyah(surah: _surah, ayah: _ayah);
    if (mounted) setState(() => _playing = false);
    if (!ok && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تعذّر تشغيل التلاوة — تحقّق من اتصالك بالإنترنت.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // A manuscript frame: an outer gold hairline and an inner rule, like
    // the border around a surah heading.
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: c.goldBorder),
        borderRadius: BorderRadius.circular(AppRadius.lg + 4),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.goldBorder.withValues(alpha: 0.6)),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const StarGlyph(size: 9),
                const SizedBox(width: 10),
                Text(
                  'كلمة اليوم الربانية',
                  style: TextStyle(
                    fontFamily: AppTheme.uiFont,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: c.gold,
                  ),
                ),
                const SizedBox(width: 10),
                const StarGlyph(size: 9),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              '﴿وَقُل رَّبِّ زِدْنِي عِلْمًا﴾',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTheme.quranFont,
                fontSize: 32,
                color: c.accent,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 12),
            Text('سورة طه: ١١٤', style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12, color: c.textMuted)),
            const SizedBox(height: 18),
            const OrnamentRule(width: 160),
            const SizedBox(height: 18),
            Text(
              '“Dan katakanlah: Wahai Tuhanku, tambahkanlah kepadaku ilmu pengetahuan.”',
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: TextStyle(fontSize: 13.5, fontStyle: FontStyle.italic, color: c.textMuted, height: 1.6),
            ),
            const SizedBox(height: 20),
            Semantics(
              button: true,
              label: _playing ? 'Henti bacaan ayat' : 'Dengar bacaan ayat',
              child: OutlinedButton.icon(
                onPressed: _toggle,
                icon: Icon(_playing ? Icons.stop_rounded : Icons.play_arrow_rounded, size: 18),
                label: Text(_playing ? 'Henti' : 'Dengar tilawah'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: c.accent,
                  side: BorderSide(color: c.accent.withValues(alpha: 0.5)),
                  shape: const StadiumBorder(),
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The semesters as a book's table of contents rather than a card grid.
class _SemesterContents extends StatelessWidget {
  const _SemesterContents();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            'اللغة العربية الربانية ١ - ٣',
            style: TextStyle(
              fontFamily: AppTheme.displayFont,
              fontWeight: FontWeight.w700,
              fontSize: 28,
              height: 1.4,
              color: c.text,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'اختر الكتاب لمتابعة الفصول والوحدات والأنشطة التفاعلية.',
          style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 14, color: c.textMuted, height: 1.6),
        ),
        const SizedBox(height: 22),
        Container(height: 1, color: c.text.withValues(alpha: 0.85)),
        for (final s in _semesters) _SemesterCard(info: s),
      ],
    );
  }
}

class _SemesterCard extends StatefulWidget {
  const _SemesterCard({required this.info});
  final _SemesterInfo info;

  @override
  State<_SemesterCard> createState() => _SemesterCardState();
}

class _SemesterCardState extends State<_SemesterCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final info = widget.info;
    final progress = info.n == 1 ? context.watch<AppState>().overallProgress : null;
    final isEnabled = info.enabled;
    final active = _hover && isEnabled;
    final narrow = MediaQuery.sizeOf(context).width < 520;

    final numeral = SizedBox(
      width: narrow ? 44 : 64,
      child: Text(
        toArabicNumerals(info.n),
        textAlign: TextAlign.start,
        style: TextStyle(
          fontFamily: AppTheme.displayFont,
          fontSize: narrow ? 38 : 48,
          fontWeight: FontWeight.w700,
          height: 1.1,
          color: isEnabled ? c.gold : c.textMuted.withValues(alpha: 0.5),
        ),
      ),
    );

    final status = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isEnabled ? Icons.check_circle_outline_rounded : Icons.lock_outline_rounded,
          size: 14,
          color: isEnabled ? c.accent : c.textMuted,
        ),
        const SizedBox(width: 5),
        Text(
          isEnabled ? 'متاح الآن' : 'قريبا',
          style: TextStyle(
            fontFamily: AppTheme.uiFont,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isEnabled ? c.accent : c.textMuted,
          ),
        ),
      ],
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                info.title,
                style: TextStyle(
                  fontFamily: AppTheme.displayFont,
                  fontWeight: FontWeight.w700,
                  fontSize: narrow ? 21 : 24,
                  height: 1.4,
                  color: isEnabled ? c.text : c.textMuted,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Padding(padding: const EdgeInsets.only(top: 8), child: status),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          info.meta,
          style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 13.5, fontWeight: FontWeight.w700, color: c.gold),
        ),
        const SizedBox(height: 4),
        Text(
          info.unitsPreview,
          style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 13, color: c.textMuted, height: 1.6),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (progress != null && progress > 0) ...[
          const SizedBox(height: 14),
          Row(
            children: [
              Text('التقدم في الفصل', style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12, color: c.textMuted)),
              const SizedBox(width: 10),
              Expanded(child: _ThinProgress(value: progress, color: c.accent, track: c.border)),
              const SizedBox(width: 10),
              Text(
                '٪${(progress * 100).round()}',
                style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 12, fontWeight: FontWeight.w800, color: c.accent),
              ),
            ],
          ),
        ],
        const SizedBox(height: 14),
        Row(
          children: [
            Text(
              isEnabled ? 'ادخل الفصل' : 'مغلق حاليا',
              style: TextStyle(
                fontFamily: AppTheme.uiFont,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isEnabled ? c.accent : c.textMuted,
              ),
            ),
            const SizedBox(width: 6),
            AnimatedSlide(
              duration: AppMotion.of(context, AppMotion.fast),
              curve: AppMotion.curve,
              offset: Offset(active ? -0.25 : 0, 0),
              child: Icon(Icons.arrow_forward_rounded, size: 16, color: isEnabled ? c.accent : c.textMuted),
            ),
          ],
        ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled
              ? () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const Semester1Screen()))
              : null,
          hoverColor: c.surface,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: narrow ? 4 : 12),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.rule))),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [numeral, const SizedBox(width: 8), Expanded(child: body)],
            ),
          ),
        ),
      ),
    );
  }
}
