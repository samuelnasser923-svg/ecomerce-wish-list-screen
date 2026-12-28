import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';

/// Top bar shared by the Cart and Product Details screens: back arrow at
/// (16,55), centered title at y=56, search at (w-96,55) and cart at
/// (w-40,55). The white background covers content scrolled underneath.
class ScreenTopBar extends StatelessWidget {
  const ScreenTopBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: 88,
      child: Stack(
        children: <Widget>[
          const Positioned.fill(child: ColoredBox(color: Colors.white)),
          Positioned(
            left: 16,
            top: 55,
            width: 24,
            height: 24,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => goBack(context),
              child: SvgPicture.asset(
                'assets/icons/icon_back.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 56,
            child: IgnorePointer(
              child: Center(
                child: Text(
                  title,
                  style: poppins(size: 20, weight: FontWeight.w500),
                ),
              ),
            ),
          ),
          Positioned(
            left: w - 96,
            top: 55,
            width: 24,
            height: 24,
            child: SvgPicture.asset(
              'assets/icons/icon_search.svg',
              width: 24,
              height: 24,
            ),
          ),
          Positioned(
            left: w - 40,
            top: 55,
            width: 24,
            height: 24,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => openCart(context),
              child: SvgPicture.asset(
                'assets/icons/icon_cart.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
