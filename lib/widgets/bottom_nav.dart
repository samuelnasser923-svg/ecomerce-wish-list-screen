import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';

/// Blue bottom navigation bar (56 high, radius 15) shown on Home, Categories,
/// Product List, Wishlist and Account. The active item sits on a white 40x40
/// circle and its icon is tinted blue, the others stay white.
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.active});

  final NavTab active;

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;
    final double step = (w - 54 - 55 - 40) / 3;
    final List<_NavItem> items = <_NavItem>[
      _NavItem(
        tab: NavTab.home,
        asset: 'assets/icons/nav_home.svg',
        onTap: () => openHome(context),
      ),
      _NavItem(
        tab: NavTab.categories,
        asset: 'assets/icons/nav_category.svg',
        onTap: () => openCategoriesTab(context),
      ),
      _NavItem(
        tab: NavTab.wishlist,
        asset: 'assets/icons/nav_heart.svg',
        onTap: () => openWishlist(context),
      ),
      _NavItem(
        tab: NavTab.account,
        asset: 'assets/icons/nav_user.svg',
        onTap: () => openAccount(context),
      ),
    ];

    return Container(
      width: double.infinity,
      height: kBottomNavHeight,
      decoration: BoxDecoration(
        color: kBlue,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: <Widget>[
          for (int i = 0; i < items.length; i++)
            Positioned(
              left: 54 + i * step,
              top: 8,
              width: 40,
              height: 40,
              child: _NavButton(item: items[i], active: items[i].tab == active),
            ),
        ],
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.tab,
    required this.asset,
    required this.onTap,
  });

  final NavTab tab;
  final String asset;
  final VoidCallback onTap;
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.item, required this.active});

  final _NavItem item;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: active ? null : item.onTap,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          if (active)
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          SvgPicture.asset(
            item.asset,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              active ? kBlue : Colors.white,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
