import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/game_link.dart';

/// Banner promosi permainan kelas langsung "Rabbaniyyah Mountain Challenge".
///
/// Membuka [kGameUrl] pada tab/tetingkap baharu supaya pelajar tidak
/// kehilangan kemajuan modul semasa apabila kembali ke app ini.
class GameBanner extends StatefulWidget {
  const GameBanner({super.key});

  @override
  State<GameBanner> createState() => _GameBannerState();
}

class _GameBannerState extends State<GameBanner> {
  bool _hover = false;
  bool _opening = false;

  Future<void> _open() async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      final uri = Uri.parse(kGameUrl);
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح رابط التحدي. حاول مرة أخرى.')),
        );
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final narrow = MediaQuery.sizeOf(context).width < 600;

    final mark = Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.goldBorder)),
      child: Icon(Icons.landscape_outlined, size: 24, color: c.gold),
    );

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'جديد · لعبة صفية مباشرة',
          style: TextStyle(
            fontFamily: AppTheme.uiFont,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: c.gold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'تحدي جبل الربانية',
          style: TextStyle(
            fontFamily: AppTheme.displayFont,
            fontWeight: FontWeight.w700,
            fontSize: 23,
            height: 1.4,
            color: c.text,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'سِبَاقٌ إِلَى الْقِمَّةِ — أجب عن الأسئلة وتسلّق الجبل مباشرة أمام الفصل.',
          style: TextStyle(fontFamily: AppTheme.uiFont, fontSize: 13.5, height: 1.7, color: c.textMuted),
        ),
      ],
    );

    final cta = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_opening)
          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: c.accent))
        else ...[
          Text(
            'ابدأ اللعب',
            style: TextStyle(
              fontFamily: AppTheme.uiFont,
              fontWeight: FontWeight.w800,
              fontSize: 14,
              color: c.accent,
            ),
          ),
          const SizedBox(width: 6),
          AnimatedSlide(
            duration: AppMotion.of(context, AppMotion.fast),
            curve: AppMotion.curve,
            offset: Offset(_hover ? -0.15 : 0, _hover ? -0.15 : 0),
            child: Icon(Icons.north_west_rounded, size: 16, color: c.accent),
          ),
        ],
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Semantics(
        button: true,
        link: true,
        child: Material(
          color: c.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            onTap: _open,
            child: AnimatedContainer(
              duration: AppMotion.of(context, AppMotion.fast),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: narrow ? 18 : 24, vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: _hover ? c.goldBorder : c.border),
              ),
              child: narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [mark, const SizedBox(width: 16), Expanded(child: text)],
                        ),
                        const SizedBox(height: 14),
                        Padding(padding: const EdgeInsetsDirectional.only(start: 68), child: cta),
                      ],
                    )
                  : Row(
                      children: [
                        mark,
                        const SizedBox(width: 20),
                        Expanded(child: text),
                        const SizedBox(width: 20),
                        cta,
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
