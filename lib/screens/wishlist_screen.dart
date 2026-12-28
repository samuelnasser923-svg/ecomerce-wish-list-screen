import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../models.dart';
import '../navigation.dart';
import '../theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/design_canvas.dart';
import '../widgets/heart_button.dart';
import '../widgets/search_header.dart';
import '../widgets/status_bar.dart';

/// Wishlist `731:1294`: logo + search header, three 398x113 cards at
/// y = 165 / 302 / 452 and the bottom navigation with "Wishlist" active.
class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  static const List<double> _cardTops = <double>[165, 302, 452];

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            for (int i = 0; i < kWishlistItems.length; i++)
              Positioned(
                left: 16,
                right: 16,
                top: _cardTops[i],
                height: 113,
                child: _WishlistCard(item: kWishlistItems[i]),
              ),
            Positioned(
              left: 16,
              top: 50,
              width: 66,
              height: 22,
              child: SvgPicture.asset(
                'assets/icons/logo_header.svg',
                width: 66,
                height: 22,
              ),
            ),
            ...buildSearchHeader(context),
            const Positioned(top: 0, left: 0, right: 0, child: FigmaStatusBar()),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavBar(active: NavTab.wishlist),
            ),
          ],
        );
      },
    );
  }
}

class _WishlistCard extends StatelessWidget {
  const _WishlistCard({required this.item});

  final WishItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: kBlueA30, width: 1),
      ),
      child: Stack(
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => openProductDetails(context),
            child: const SizedBox.expand(),
          ),
          // Image 120x113, radius 15 with its own border.
          Positioned(
            left: 0,
            top: 0,
            width: 120,
            height: 113,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: Image.asset(item.image, fit: BoxFit.cover),
                  ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: kBlueA30, width: 1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 128,
            top: 14,
            child: Text(
              item.title,
              style: poppins(size: 18, weight: FontWeight.w500),
            ),
          ),
          Positioned(
            left: 128,
            top: 48,
            width: 15,
            height: 15,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: item.dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 151,
            top: 46,
            child: Text(item.colorText, style: poppins(size: 14)),
          ),
          Positioned(
            left: 128,
            top: 79,
            child: Text(
              item.currentPrice,
              style: poppins(size: 18, weight: FontWeight.w500),
            ),
          ),
          Positioned(
            left: item.oldPriceX,
            top: 81,
            child: Text(
              item.oldPrice,
              style: poppins(size: 11, color: kDarkA60),
            ),
          ),
          Positioned(
            left: item.strikeX,
            top: 91,
            width: 49,
            height: 1,
            child: const ColoredBox(color: kBlueA60),
          ),
          // "Add to Cart" button – right 16, top 69, 100x36.
          Positioned(
            right: 16,
            top: 69,
            width: 100,
            height: 36,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                AppState.setCartQty(math.max(1, AppState.cartQty.value));
                openCart(context);
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: kBlue,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'Add to Cart',
                  style: poppins(
                    size: 14,
                    weight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: 8,
            child: HeartButton(
              size: 30,
              filled: true,
              onTap: () => openProductDetails(context),
            ),
          ),
        ],
      ),
    );
  }
}
