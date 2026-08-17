import 'package:flutter/material.dart';
import '../../utils/localization/app_localizations.dart';

class FontControls extends StatelessWidget {
  final double fontScale;
  final ValueChanged<double> onFontScaleChanged;
  final Color textColor;
  final ValueChanged<Color> onTextColorChanged;

  const FontControls({
    super.key,
    required this.fontScale,
    required this.onFontScaleChanged,
    required this.textColor,
    required this.onTextColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).t('font_size'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        Slider(
          value: fontScale,
          min: 0.8,
          max: 1.8,
          divisions: 10,
          label: fontScale.toStringAsFixed(1),
          onChanged: onFontScaleChanged,
        ),
        const SizedBox(height: 12),
        Text(
          AppLocalizations.of(context).t('text_color'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          children: [
            _ColorDot(
              color: Colors.black,
              isSelected: textColor == Colors.black,
              onTap: onTextColorChanged,
            ),
            _ColorDot(
              color: Colors.brown,
              isSelected: textColor == Colors.brown,
              onTap: onTextColorChanged,
            ),
            _ColorDot(
              color: Colors.teal,
              isSelected: textColor == Colors.teal,
              onTap: onTextColorChanged,
            ),
            _ColorDot(
              color: Colors.indigo,
              isSelected: textColor == Colors.indigo,
              onTap: onTextColorChanged,
            ),
          ],
        ),
      ],
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final ValueChanged<Color> onTap;

  const _ColorDot({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => onTap(color),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            width: isSelected ? 3 : 1,
            color: isSelected ? Colors.amber : Colors.white70,
          ),
        ),
      ),
    );
  }
}
