import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// White circular heart button with the soft drop shadow from the design.
///
/// [size] 30 for the regular one, 16 for the small one on home cards.
class HeartButton extends StatelessWidget {
  const HeartButton({
    super.key,
    this.size = 30,
    this.filled = false,
    this.onTap,
  });

  final double size;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final double s = size / 30.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 10 * s,
              offset: Offset(0, 5 * s),
            ),
          ],
        ),
        child: SvgPicture.asset(
          filled
              ? 'assets/icons/icon_heart_filled.svg'
              : 'assets/icons/icon_heart_outline.svg',
          width: 24 * s,
          height: 24 * s,
        ),
      ),
    );
  }
}
