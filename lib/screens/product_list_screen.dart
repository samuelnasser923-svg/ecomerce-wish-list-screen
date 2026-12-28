import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models.dart';
import '../navigation.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/design_canvas.dart';
import '../widgets/product_cards.dart';
import '../widgets/search_header.dart';
import '../widgets/status_bar.dart';

/// Product list `726:650`: logo + search header, 2-column scrollable grid of
/// 6 cards, bottom navigation with "Categories" active.
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        final double cardWidth = (w - 32 - 16) / 2;
        return Stack(
          children: <Widget>[
            // Grid starts at y = 165 (below logo + search bar) and scrolls
            // behind the bottom navigation, exactly like the design.
            Positioned(
              left: 0,
              right: 0,
              top: 165,
              bottom: 0,
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 72),
                physics: const ClampingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 237,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: kGridProducts.length,
                itemBuilder: (BuildContext context, int index) {
                  return GridProductCard(
                    product: kGridProducts[index],
                    width: cardWidth,
                  );
                },
              ),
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
              child: BottomNavBar(active: NavTab.categories),
            ),
          ],
        );
      },
    );
  }
}
