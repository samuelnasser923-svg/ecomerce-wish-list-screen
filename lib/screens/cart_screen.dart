import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/screen_top_bar.dart';
import '../widgets/status_bar.dart';
import '../widgets/stepper.dart';

/// Cart screen `604:890`: one cart item card, delete + quantity stepper and
/// the sticky total price / "Check Out" bar. No bottom navigation.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return ValueListenableBuilder<int>(
          valueListenable: AppState.cartQty,
          builder: (BuildContext context, int qty, Widget? _) {
            return Stack(
              children: <Widget>[
                Positioned(
                  left: 0,
                  right: 0,
                  top: 88,
                  bottom: 0,
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 162),
                    child: qty > 0
                        ? _CartItemCard(qty: qty)
                        : const SizedBox.shrink(),
                  ),
                ),
                const ScreenTopBar(title: 'Cart'),
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: FigmaStatusBar(),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 146,
                  child: _CartBottomBar(qty: qty),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

/// Frame 64 – (16,106) 398x113, radius 15, 1px border.
class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.qty});

  final int qty;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 113,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: kBlueA30, width: 1),
      ),
      child: Stack(
        children: <Widget>[
          // Frame 65 – image 120x113 with rounded corners and border.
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
                    child: Image.asset(
                      'assets/images/product_3.jpg',
                      fit: BoxFit.cover,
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
                ],
              ),
            ),
          ),
          Positioned(
            left: 128,
            top: 16,
            child: Text(
              'Nike Air Jordon',
              style: poppins(size: 18, weight: FontWeight.w500),
            ),
          ),
          Positioned(
            left: 128,
            top: 49,
            width: 15,
            height: 15,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFBB3219),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 151,
            top: 47,
            child: Text(
              'Orange  Size: 40',
              style: poppins(size: 14, color: kDarkA60),
            ),
          ),
          // Rectangle 10 – small divider between "Orange" and "Size: 40".
          Positioned(
            left: 205,
            top: 49,
            width: 2,
            height: 15,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const ColoredBox(color: Color(0xFF6A6695)),
            ),
          ),
          Positioned(
            left: 128,
            top: 81,
            child: Text(
              'EGP 3,500',
              style: poppins(size: 18, weight: FontWeight.w500),
            ),
          ),
          Positioned(
            right: 8,
            bottom: 8,
            child: QtyStepper(
              qty: qty,
              onMinus: qty > 1 ? () => AppState.setCartQty(qty - 1) : null,
              onPlus: () => AppState.setCartQty(qty + 1),
            ),
          ),
          Positioned(
            right: 8,
            top: 8,
            width: 24,
            height: 24,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => AppState.setCartQty(0),
              child: SvgPicture.asset(
                'assets/icons/icon_trash.svg',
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

class _CartBottomBar extends StatelessWidget {
  const _CartBottomBar({required this.qty});

  final int qty;

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;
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
          child: Container(
            decoration: BoxDecoration(
              color: kBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: Center(
                    child: Text(
                      'Check Out',
                      style: poppins(
                        size: 20,
                        weight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 32,
                  top: 12,
                  width: 24,
                  height: 24,
                  child: SvgPicture.asset(
                    'assets/icons/icon_arrow_right.svg',
                    width: 24,
                    height: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
