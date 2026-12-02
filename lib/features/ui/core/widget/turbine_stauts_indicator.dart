import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';

class TurbineStautsIndicator extends StatelessWidget {
  final String label;
  final bool onLine;
  final Color _background;
  final Color _foreground;
  const TurbineStautsIndicator({
    super.key,
    this.label = "",
    this.onLine = false,
  }) : _background = onLine ? DefaultColors.successBg : const Color(0xFFE8ECEC),
       _foreground = onLine ? DefaultColors.successBg : const Color(0xFF3B4F52);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _foreground,
        ),
      ),
    );
  }
}
