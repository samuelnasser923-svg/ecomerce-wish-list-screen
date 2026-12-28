import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/heart_button.dart';
import '../widgets/screen_top_bar.dart';
import '../widgets/status_bar.dart';
import '../widgets/stepper.dart';

/// Product Details `620:1083`. No bottom navigation; back arrow + cart icon in
/// the top bar, image carousel, product info, description, size & color
/// selectors and the sticky total price / "Add to cart" bar.
class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late int _qty = AppState.cartQty.value < 1 ? 1 : AppState.cartQty.value;
  int _sizeIndex = 2; // "40"
  int _colorIndex = 1; // #bc3018
  int _page = 0;
  bool _liked = false;

  final PageController _pageController = PageController();

  static const List<String> _sizes = <String>['38', '39', '40', '41', '42'];
  static const List<Color> _colors = <Color>[
    Color(0xFF2F2929),
    Color(0xFFBC3018),
    Color(0xFF0973DD),
    Color(0xFF02B935),
    Color(0xFFFF645A),
  ];
  static const List<String> _images = <String>[
    'assets/images/details_main.jpg',
    'assets/images/details_alt_1.jpg',
    'assets/images/details_alt_2.jpg',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _addToCart() {
    AppState.setCartQty(_qty);
    openCart(context);
  }

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            // Scrollable content below the top bar.
            Positioned(
              left: 0,
              right: 0,
              top: 88,
              bottom: 0,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 168),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _buildCarousel(),
                    const SizedBox(height: 24),
                    Row(
                      children: <Widget>[
                        Text(
                          'Nike Air Jordon',
                          style: poppins(size: 18, weight: FontWeight.w500),
                        ),
                        const Spacer(),
                        Text(
                          'EGP 3,500',
                          style: poppins(size: 18, weight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 42,
                      child: Stack(
                        children: <Widget>[
                          Positioned(
                            left: 0,
                            top: 0,
                            width: 102,
                            height: 34,
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: kBlueA30, width: 1),
                              ),
                              child: Text(
                                '3,230 Sold',
                                style: poppins(
                                  size: 14,
                                  weight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 118,
                            top: 9,
                            width: 15,
                            height: 15,
                            child: SvgPicture.asset(
                              'assets/icons/icon_star.svg',
                              width: 15,
                              height: 15,
                            ),
                          ),
                          Positioned(
                            left: 137,
                            top: 8,
                            child: Text(
                              '4.8 (7,500)',
                              style: poppins(size: 14),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: QtyStepper(
                              qty: _qty,
                              onMinus: _qty > 1
                                  ? () => setState(() => _qty--)
                                  : null,
                              onPlus: () => setState(() => _qty++),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Description',
                      style: poppins(size: 18, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: math.min(381, w - 32),
                        child: Text(
                          'Nike is a multinational corporation that designs, develops, and sells athletic footwear ,apparel, and accessories......Read More',
                          style: poppins(size: 14, color: kDarkA60),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Size',
                      style: poppins(size: 18, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        for (int i = 0; i < _sizes.length; i++) ...<Widget>[
                          if (i > 0) const SizedBox(width: 8),
                          _buildSize(i),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Color',
                      style: poppins(size: 18, weight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        for (int i = 0; i < _colors.length; i++) ...<Widget>[
                          if (i > 0) const SizedBox(width: 8),
                          _buildColor(i),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const ScreenTopBar(title: 'Product Details'),
            const Positioned(top: 0, left: 0, right: 0, child: FigmaStatusBar()),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 152,
              child: _DetailsBottomBar(qty: _qty, onAddToCart: _addToCart),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCarousel() {
    return SizedBox(
      height: 300,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: PageView.builder(
                controller: _pageController,
                itemCount: _images.length,
                onPageChanged: (int i) => setState(() => _page = i),
                itemBuilder: (BuildContext context, int index) {
                  return Image.asset(_images[index], fit: BoxFit.cover);
                },
              ),
            ),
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
          Positioned(
            top: 16,
            right: 16,
            child: HeartButton(
              size: 30,
              filled: _liked,
              onTap: () => setState(() => _liked = !_liked),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: Center(child: _CarouselDots(active: _page)),
          ),
        ],
      ),
    );
  }

  Widget _buildSize(int index) {
    final bool selected = _sizeIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _sizeIndex = index),
      child: Container(
        width: 35,
        height: 35,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? kBlue : Colors.white,
          shape: BoxShape.circle,
        ),
        child: Text(
          _sizes[index],
          style: poppins(size: 14, color: selected ? Colors.white : kDark),
        ),
      ),
    );
  }

  Widget _buildColor(int index) {
    final bool selected = _colorIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _colorIndex = index),
      child: Container(
        width: 35,
        height: 35,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _colors[index],
          shape: BoxShape.circle,
        ),
        child: selected
            ? SvgPicture.asset(
                'assets/icons/icon_check.svg',
                width: 20,
                height: 20,
              )
            : null,
      ),
    );
  }
}

/// Active pill (30x7) + two 7x7 circles, 60px wide in total.
class _CarouselDots extends StatelessWidget {
  const _CarouselDots({required this.active});

  final int active;

  @override
  Widget build(BuildContext context) {
    final Widget pill = Container(
      width: 30,
      height: 7,
      decoration: BoxDecoration(
        color: kBlue,
        borderRadius: BorderRadius.circular(30),
      ),
    );
    final Widget dot = Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: kBlue, width: 1),
      ),
    );
    final List<Widget> children;
    if (active == 0) {
      children = <Widget>[pill, const SizedBox(width: 10), dot, const SizedBox(width: 6), dot];
    } else if (active == 1) {
      children = <Widget>[dot, const SizedBox(width: 10), pill, const SizedBox(width: 6), dot];
    } else {
      children = <Widget>[dot, const SizedBox(width: 6), dot, const SizedBox(width: 10), pill];
    }
    return Row(mainAxisSize: MainAxisSize.min, children: children);
  }
}

class _DetailsBottomBar extends StatelessWidget {
  const _DetailsBottomBar({required this.qty, required this.onAddToCart});

  final int qty;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;
    // Button (144,780) 270x48 at 430 -> right margin 16, left >= 112 so the
    // total price labels stay clear on narrower screens.
    final double buttonLeft = math.max(w - 16 - 270, 112);
    final double buttonWidth = w - 16 - buttonLeft;

    return Stack(
      children: <Widget>[
        Positioned(
          left: 16,
          top: 0,
          child: Text(
            'Total price',
            style: poppins(
              size: 18,
              weight: FontWeight.w500,
              color: kDarkA60,
            ),
          ),
        ),
        Positioned(
          left: 16,
          top: 30,
          child: Text(
            formatEgp(AppState.unitPrice * qty),
            style: poppins(size: 18, weight: FontWeight.w500),
          ),
        ),
        Positioned(
          left: buttonLeft,
          top: 0,
          width: buttonWidth,
          height: 48,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onAddToCart,
            child: Container(
              decoration: BoxDecoration(
                color: kBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: <Widget>[
                  Positioned(
                    left: 32,
                    top: 12,
                    width: 24,
                    height: 24,
                    child: SvgPicture.asset(
                      'assets/icons/icon_add_to_cart.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  Positioned(
                    left: 80,
                    top: 15,
                    child: Text(
                      'Add to cart',
                      style: poppins(
                        size: 20,
                        weight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
