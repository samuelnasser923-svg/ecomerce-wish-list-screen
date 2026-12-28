import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models.dart';
import '../navigation.dart';
import '../theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/design_canvas.dart';
import '../widgets/product_cards.dart';
import '../widgets/search_header.dart';
import '../widgets/status_bar.dart';

/// Home screen `14:116`.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            // Scroll viewport Frame 83: (16,156) 414x717 -> starts under the
            // header and ends at the top of the bottom navigation.
            Positioned(
              left: 0,
              right: 0,
              top: 156,
              height: h - 156 - kBottomNavHeight,
              child: const _HomeScrollBody(),
            ),
            Positioned(
              left: 17,
              top: 50,
              width: 66,
              height: 22,
              child: SvgPicture.asset(
                'assets/icons/logo_header.svg',
                width: 66,
                height: 22,
              ),
            ),
            ...buildSearchHeader(context, margin: 17, top: 90, cartGap: 24),
            const Positioned(top: 0, left: 0, right: 0, child: FigmaStatusBar()),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavBar(active: NavTab.home),
            ),
          ],
        );
      },
    );
  }
}

/// Vertically scrolling home content. Every offset is the Figma Y coordinate
/// minus 156 (top of the scroll viewport).
class _HomeScrollBody extends StatelessWidget {
  const _HomeScrollBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: SizedBox(
        height: 1530,
        child: Stack(
          children: <Widget>[
            // Group 11 – banner carousel (16,156) 398x200.
            const Positioned(
              left: 16,
              right: 16,
              top: 0,
              height: 200,
              child: _BannerCarousel(),
            ),
            Positioned(
              left: 16,
              top: 224,
              child: Text(
                'Categories',
                style: poppins(size: 18, weight: FontWeight.w500),
              ),
            ),
            Positioned(
              right: 17,
              top: 224,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => openProductList(context),
                child: Text('view all', style: poppins(size: 12)),
              ),
            ),
            // Frame 18 (16,414) 412x144.
            const Positioned(
              left: 0,
              right: 0,
              top: 258,
              height: 144,
              child: _CategoryRow(
                items: <_CircleItem>[
                  _CircleItem(
                    'assets/images/cat_womens_fashion.jpg',
                    'Women’s\nfashion',
                  ),
                  _CircleItem(
                    'assets/images/cat_mens_fashion.jpg',
                    'men’s\nfashion',
                  ),
                  _CircleItem(
                    'assets/images/cat_laptops.jpg',
                    'Laptops &\nElectronics',
                  ),
                  _CircleItem(
                    'assets/images/cat_baby_toys.jpg',
                    'Baby &\nToys',
                  ),
                ],
                gaps: <double>[16, 16, 16],
              ),
            ),
            // Frame 26 (16,574) 412x126.
            const Positioned(
              left: 0,
              right: 0,
              top: 418,
              height: 126,
              child: _CategoryRow(
                items: <_CircleItem>[
                  _CircleItem('assets/images/cat_beauty.jpg', 'Beauty'),
                  _CircleItem(
                    'assets/images/cat_headphones.jpg',
                    'Headphones',
                  ),
                  _CircleItem(
                    'assets/images/cat_skincare.jpg',
                    'Skincare',
                    width: 96,
                  ),
                  _CircleItem(
                    'assets/images/cat_cameras.jpg',
                    'Cameras',
                    width: 91,
                  ),
                ],
                gaps: <double>[16, 20, 16],
              ),
            ),
            Positioned(
              left: 16,
              top: 568,
              child: Text(
                'Home Appliance',
                style: poppins(size: 18, weight: FontWeight.w500),
              ),
            ),
            // Frame 19 (16,758) 412x211.
            const Positioned(
              left: 0,
              right: 0,
              top: 602,
              height: 211,
              child: _HorizontalCards(products: kHomeAppliances),
            ),
            // Frame 17 (16,993) 397x110 – Nike banner.
            const Positioned(
              left: 16,
              right: 16,
              top: 837,
              height: 110,
              child: _NikeBanner(),
            ),
            Positioned(
              left: 16,
              top: 971,
              child: Text(
                'New Arrival',
                style: poppins(size: 18, weight: FontWeight.w500),
              ),
            ),
            // Frame 22 (16,1161) 414x211.
            const Positioned(
              left: 0,
              right: 0,
              top: 1005,
              height: 211,
              child: _HorizontalCards(products: kNewArrivals),
            ),
            Positioned(
              left: 16,
              top: 1240,
              child: Text(
                'Smart Watch',
                style: poppins(size: 18, weight: FontWeight.w500),
              ),
            ),
            // Frame 36 (16,1430) 414x235.
            const Positioned(
              left: 0,
              right: 0,
              top: 1274,
              height: 235,
              child: _HorizontalCards(products: kSmartWatches),
            ),
          ],
        ),
      ),
    );
  }
}

class _HorizontalCards extends StatelessWidget {
  const _HorizontalCards({required this.products});

  final List<HomeProduct> products;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (int i = 0; i < products.length; i++) ...<Widget>[
            if (i > 0) const SizedBox(width: 16),
            HomeProductCard(product: products[i]),
          ],
        ],
      ),
    );
  }
}

class _CircleItem {
  const _CircleItem(this.image, this.label, {this.width = 100});

  final String image;
  final String label;
  final double width;
}

/// Horizontally scrollable row of circular category images with a label
/// underneath (8px below the circle, centered, max 2 lines).
class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.items, required this.gaps});

  final List<_CircleItem> items;
  final List<double> gaps;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (int i = 0; i < items.length; i++) ...<Widget>[
            if (i > 0) SizedBox(width: gaps[i - 1]),
            _CategoryCircle(item: items[i]),
          ],
        ],
      ),
    );
  }
}

class _CategoryCircle extends StatelessWidget {
  const _CategoryCircle({required this.item});

  final _CircleItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => openProductList(context),
      child: SizedBox(
        width: item.width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ClipOval(
              child: SizedBox(
                width: item.width,
                height: 100,
                child: Image.asset(item.image, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: poppins(size: 14),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nike / Adidas promo banner (Frame 17, 397x110).
class _NikeBanner extends StatelessWidget {
  const _NikeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: kNikeBannerBg,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: kBlueA30, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: <Widget>[
          // Frame 16 (270,993) 143x110 – blue background + black shoe.
          // Image fill 297f8233 (530x795) rendered at 148x222 with top-left
          // (-2,-58) relative to the frame (matches the Figma render).
          Positioned(
            right: 0,
            top: 0,
            width: 143,
            height: 110,
            child: ClipRect(
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: <Widget>[
                  Positioned(
                    left: -2,
                    top: -58,
                    width: 148,
                    height: 222,
                    child: Image.asset(
                      'assets/images/nike_banner_bg.jpg',
                      fit: BoxFit.fill,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Red shoe (64:113): image 150 x 188.4, rotated -28.7° around its
          // center which sits at (208, 72) relative to the banner (matches
          // the Figma render; clipped by the banner edges).
          Positioned(
            left: 133,
            top: -22.22,
            width: 150,
            height: 150 * 2500 / 1990,
            child: Transform.rotate(
              angle: -28.7 * math.pi / 180,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/nike_banner_shoe.png',
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 21,
            width: 24,
            height: 10,
            child: SvgPicture.asset(
              'assets/icons/nike_logo.svg',
              width: 24,
              height: 10,
            ),
          ),
          Positioned(
            left: 52,
            top: 21,
            width: 24,
            height: 10,
            child: SvgPicture.asset(
              'assets/icons/adidas_logo.svg',
              width: 24,
              height: 10,
            ),
          ),
          Positioned(
            left: 24,
            top: 45,
            child: Text('FOOTWEAR', style: poppins(size: 14)),
          ),
          Positioned(
            left: 24,
            top: 69,
            child: Text(
              'up to 50% off',
              style: poppins(
                size: 20,
                weight: FontWeight.w500,
                lineHeight: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Banner carousel (component set `34:11`: Default / Variant2 / Variant3)
// ---------------------------------------------------------------------------

class _BannerCarousel extends StatefulWidget {
  const _BannerCarousel();

  @override
  State<_BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<_BannerCarousel> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        PageView(
          controller: _controller,
          onPageChanged: (int i) => setState(() => _index = i),
          children: const <Widget>[
            _HeadphonesBanner(),
            _MakeupBanner(),
            _LaptopsBanner(),
          ],
        ),
        // Dots Group 9 – (175.12, 182) 45.77 x 10, 9.95px dots, 7.96 gap.
        Positioned(
          left: 0,
          right: 0,
          bottom: 8,
          child: IgnorePointer(
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  for (int i = 0; i < 3; i++) ...<Widget>[
                    if (i > 0) const SizedBox(width: 7.96),
                    Container(
                      width: 9.95,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _index ? kBlue : Colors.white,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _bannerBase({required String image, required List<Widget> children}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(15),
    child: Stack(
      children: <Widget>[
        Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),
        ...children,
      ],
    ),
  );
}

Widget _bannerText(
  String text, {
  required double left,
  required double top,
  required double size,
  FontWeight weight = FontWeight.w400,
  required Color color,
}) {
  return Positioned(
    left: left,
    top: top,
    child: Text(
      text,
      softWrap: true,
      style: poppins(size: size, weight: weight, color: color),
    ),
  );
}

Widget _shopNowButton(
  BuildContext context, {
  required double left,
  required double top,
  required Color color,
  required Color textColor,
}) {
  return Positioned(
    left: left,
    top: top,
    width: 112.43,
    height: 38,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => openProductList(context),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 21.89,
              top: 10,
              child: Text(
                'Shop Now',
                style: poppins(size: 14, color: textColor),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _HeadphonesBanner extends StatelessWidget {
  const _HeadphonesBanner();

  @override
  Widget build(BuildContext context) {
    return _bannerBase(
      image: 'assets/images/banner_headphones.jpg',
      children: <Widget>[
        _bannerText(
          'UP TO',
          left: 15.92,
          top: 33,
          size: 22,
          weight: FontWeight.w500,
          color: kBlue,
        ),
        _bannerText(
          '25% OFF',
          left: 15.92,
          top: 59,
          size: 20,
          weight: FontWeight.w600,
          color: kBlue,
        ),
        _bannerText(
          'For all Headphones \n& AirPods',
          left: 15.92,
          top: 85,
          size: 14,
          color: kBlue,
        ),
        _shopNowButton(
          context,
          left: 15.92,
          top: 129,
          color: kBlue,
          textColor: Colors.white,
        ),
      ],
    );
  }
}

class _MakeupBanner extends StatelessWidget {
  const _MakeupBanner();

  @override
  Widget build(BuildContext context) {
    return _bannerBase(
      image: 'assets/images/banner_makeup.jpg',
      children: <Widget>[
        _bannerText(
          'UP TO',
          left: 221.8,
          top: 28,
          size: 22,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
        _bannerText(
          '30% OFF',
          left: 221.8,
          top: 54,
          size: 20,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
        _bannerText(
          'For all Makeup\n& Skincare',
          left: 222.8,
          top: 80,
          size: 14,
          color: Colors.white,
        ),
        _shopNowButton(
          context,
          left: 221.8,
          top: 124,
          color: kBlue,
          textColor: Colors.white,
        ),
      ],
    );
  }
}

class _LaptopsBanner extends StatelessWidget {
  const _LaptopsBanner();

  @override
  Widget build(BuildContext context) {
    return _bannerBase(
      image: 'assets/images/banner_laptops.jpg',
      children: <Widget>[
        _bannerText(
          'UP TO',
          left: 15.84,
          top: 46,
          size: 22,
          weight: FontWeight.w500,
          color: kBlue,
        ),
        _bannerText(
          '20% OFF',
          left: 14.84,
          top: 72,
          size: 20,
          weight: FontWeight.w600,
          color: kBlue,
        ),
        _bannerText(
          'For Laptops\n& Mobiles',
          left: 15.84,
          top: 98,
          size: 14,
          color: kBlue,
        ),
        _shopNowButton(
          context,
          left: 15.84,
          top: 142,
          color: Colors.white,
          textColor: kBlue,
        ),
      ],
    );
  }
}
