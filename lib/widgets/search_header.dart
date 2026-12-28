import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';

/// Returns the positioned widgets of the shared header (search field + cart
/// button). Spread it directly into the screen's `Stack` children.
///
/// Home uses `margin: 17, top: 90, cartGap: 24`, the other screens use the
/// defaults (`margin: 16, top: 91, cartGap: 26`).
List<Widget> buildSearchHeader(
  BuildContext context, {
  double margin = 16,
  double top = 91,
  double cartGap = 26,
}) {
  final double w = MediaQuery.sizeOf(context).width;
  final double cartLeft = w - margin - 24;
  final double barWidth = cartLeft - cartGap - margin;
  return <Widget>[
    Positioned(
      left: margin,
      top: top,
      width: barWidth,
      height: 50,
      child: const _SearchBar(),
    ),
    Positioned(
      left: cartLeft,
      top: top + 13,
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
  ];
}

class _SearchBar extends StatefulWidget {
  const _SearchBar();

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: kBlue, width: 1),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 24,
            top: 13,
            width: 24,
            height: 24,
            child: SvgPicture.asset(
              'assets/icons/icon_search.svg',
              width: 24,
              height: 24,
            ),
          ),
          Positioned(
            left: 56,
            top: 16,
            right: 12,
            child: TextField(
              controller: _controller,
              maxLines: 1,
              cursorColor: kDark,
              cursorWidth: 1.2,
              style: poppins(size: 14, weight: FontWeight.w300),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: 'what do you search for?',
                hintStyle: poppins(
                  size: 14,
                  weight: FontWeight.w300,
                  color: kDarkA60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
