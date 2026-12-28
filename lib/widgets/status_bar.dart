import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The status bar drawn in the Figma frames: white background, "9:41" on the
/// left and signal / wifi / battery icons on the right (SVG exported from the
/// design file). Only the inner screens have it – splash / sign in / sign up
/// don't.
class FigmaStatusBar extends StatelessWidget {
  const FigmaStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 20.89,
            top: 14,
            width: 54,
            height: 18,
            child: Text(
              '9:41',
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black,
                height: 18 / 15,
                leadingDistribution: TextLeadingDistribution.even,
                letterSpacing: -0.165,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          Positioned(
            left: w - 84,
            top: 16,
            width: 67,
            height: 11.5,
            child: SvgPicture.asset(
              'assets/icons/status_icons.svg',
              width: 67,
              height: 11.5,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
