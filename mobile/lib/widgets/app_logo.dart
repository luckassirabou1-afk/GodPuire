import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Logo officiel GodPuire : carré vert arrondi avec un "G" jaune,
/// suivi (en option) du nom de la marque en toutes lettres :
/// "God" en jaune + "Puire" en vert (SANS accent sur le "é").
///
/// À réutiliser sur TOUTES les interfaces de l'app (splash, login,
/// register, app bar, etc.) pour garder une identité visuelle unique.
class AppLogo extends StatelessWidget {
  /// Taille du carré de l'icône.
  final double iconSize;

  /// Si true, affiche le mot "GodPuire" sous l'icône.
  final bool showWordmark;

  /// Taille de police du wordmark (si affiché).
  final double wordmarkFontSize;

  const AppLogo({
    super.key,
    this.iconSize = 140,
    this.showWordmark = true,
    this.wordmarkFontSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LogoIcon(size: iconSize),
        if (showWordmark) ...[
          const SizedBox(height: 20),
          _Wordmark(fontSize: wordmarkFontSize),
        ],
      ],
    );
  }
}

/// Le carré vert arrondi avec le "G" jaune au centre.
class _LogoIcon extends StatelessWidget {
  final double size;

  const _LogoIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.brandGreen,
        borderRadius: BorderRadius.circular(size * 0.26),
      ),
      alignment: Alignment.center,
      child: Text(
        'G',
        style: TextStyle(
          color: AppColors.brandGold,
          fontSize: size * 0.5,
          fontWeight: FontWeight.w800,
          height: 1,
        ),
      ),
    );
  }
}

/// Le texte "GodPuire" : "God" en jaune, "Puire" en vert, sans accent.
class _Wordmark extends StatelessWidget {
  final double fontSize;

  const _Wordmark({required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'God',
            style: TextStyle(color: AppColors.brandGold),
          ),
          TextSpan(
            text: 'Puire',
            style: TextStyle(color: AppColors.brandGreen),
          ),
        ],
      ),
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w800,
        height: 1,
        letterSpacing: -0.5,
      ),
    );
  }
}
