import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme.dart';

/// Blue rounded quantity stepper (122 x 42) used on Product Details and Cart.
class QtyStepper extends StatelessWidget {
  const QtyStepper({
    super.key,
    required this.qty,
    this.onMinus,
    this.onPlus,
  });

  final int qty;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  static const double stepperWidth = 122;
  static const double stepperHeight = 42;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: stepperWidth,
      height: stepperHeight,
      decoration: BoxDecoration(
        color: kBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 16,
            top: 11,
            width: 20,
            height: 20,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onMinus,
              child: SvgPicture.asset(
                'assets/icons/stepper_minus.svg',
                width: 20,
                height: 20,
              ),
            ),
          ),
          Positioned.fill(
            child: Center(
              child: Text(
                '$qty',
                style: poppins(
                  size: 18,
                  weight: FontWeight.w500,
                  color: kWhite,
                ),
              ),
            ),
          ),
          Positioned(
            left: 86,
            top: 11,
            width: 20,
            height: 20,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onPlus,
              child: SvgPicture.asset(
                'assets/icons/stepper_plus.svg',
                width: 20,
                height: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
