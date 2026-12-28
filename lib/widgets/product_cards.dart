import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../models.dart';
import '../navigation.dart';
import '../theme.dart';
import 'heart_button.dart';

/// 158px wide card used in the horizontal rows on the Home screen.
///
/// Short variant: 158 x 211 (Home Appliance / New Arrival).
/// Tall variant: 158 x 235 with a 2-line title, old price and rating
/// (Smart Watch).
class HomeProductCard extends StatefulWidget {
  const HomeProductCard({super.key, required this.product});

  final HomeProduct product;

  @override
  State<HomeProductCard> createState() => _HomeProductCardState();
}

class _HomeProductCardState extends State<HomeProductCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final HomeProduct p = widget.product;
    final bool tall = p.tall;
    const double w = 158;
    final double h = tall ? 235 : 211;

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => openProductDetails(context),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: kBlueA30, width: 1),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 0,
                      top: 0,
                      width: w,
                      height: 122,
                      child: Image.asset(p.image, fit: BoxFit.cover),
                    ),
                    Positioned(
                      left: 8,
                      top: 130,
                      width: w - 16,
                      child: Text(
                        p.title,
                        maxLines: 2,
                        overflow: TextOverflow.clip,
                        style: poppins(size: 14),
                      ),
                    ),
                    if (!tall) ...<Widget>[
                      Positioned(
                        left: 8,
                        top: 156,
                        child: Text(
                          p.reviewLine ?? '',
                          style: poppins(size: 12),
                        ),
                      ),
                      Positioned(
                        left: 94,
                        top: 156,
                        width: 15,
                        height: 15,
                        child: SvgPicture.asset(
                          'assets/icons/icon_star.svg',
                          width: 15,
                          height: 15,
                        ),
                      ),
                      Positioned(
                        left: 8,
                        top: 182,
                        child: Text(p.price, style: poppins(size: 12)),
                      ),
                    ] else ...<Widget>[
                      Positioned(
                        left: 8,
                        top: 174,
                        child: Text(p.price, style: poppins(size: 12)),
                      ),
                      Positioned(
                        left: 79,
                        top: 175,
                        child: Text(
                          p.oldPrice ?? '',
                          style: poppins(size: 11, color: kBlueA60),
                        ),
                      ),
                      Positioned(
                        left: 80,
                        top: 185,
                        width: 49,
                        height: 1,
                        child: const ColoredBox(color: kBlueA60),
                      ),
                      Positioned(
                        left: 8,
                        top: 200,
                        child: Text('Review', style: poppins(size: 12)),
                      ),
                      Positioned(
                        left: 57,
                        top: 200,
                        child: Text(
                          p.rating ?? '',
                          style: poppins(size: 12),
                        ),
                      ),
                      Positioned(
                        left: 91,
                        top: 201,
                        width: 15,
                        height: 15,
                        child: SvgPicture.asset(
                          'assets/icons/icon_star.svg',
                          width: 15,
                          height: 15,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 134,
            top: 8,
            child: HeartButton(
              size: 16,
              filled: _liked,
              onTap: () => setState(() => _liked = !_liked),
            ),
          ),
          Positioned(
            left: 120,
            top: tall ? 197 : 173,
            width: 30,
            height: 30,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => AppState.addToCart(1),
              child: SvgPicture.asset(
                'assets/icons/icon_plus_circle.svg',
                width: 30,
                height: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 2-column grid card of the Product List screen (237 high, width flexible).
class GridProductCard extends StatefulWidget {
  const GridProductCard({super.key, required this.product, required this.width});

  final GridProduct product;
  final double width;

  @override
  State<GridProductCard> createState() => _GridProductCardState();
}

class _GridProductCardState extends State<GridProductCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final GridProduct p = widget.product;
    final double w = widget.width;

    return SizedBox(
      width: w,
      height: 237,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => openProductDetails(context),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: kBlueA30, width: 2),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 0,
                      top: 0,
                      width: w,
                      height: 128,
                      child: Image.asset(p.image, fit: BoxFit.cover),
                    ),
                    Positioned(
                      left: 8,
                      top: 136,
                      width: w - 16,
                      child: Text(
                        kNikeTitle,
                        maxLines: 2,
                        overflow: TextOverflow.clip,
                        style: poppins(size: 14),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      top: 180,
                      child: Text(p.currentPrice, style: poppins(size: 14)),
                    ),
                    Positioned(
                      left: 86,
                      top: 180,
                      child: Text(
                        p.oldPrice,
                        style: poppins(size: 11, color: kBlueA60),
                      ),
                    ),
                    Positioned(
                      left: 86,
                      top: 190,
                      width: 49,
                      height: 1,
                      child: const ColoredBox(color: kBlueA60),
                    ),
                    Positioned(
                      left: 8,
                      top: 206,
                      child: Text('Review', style: poppins(size: 12)),
                    ),
                    Positioned(
                      left: 53,
                      top: 206,
                      child: Text(p.rating, style: poppins(size: 12)),
                    ),
                    Positioned(
                      left: 85,
                      top: 206,
                      width: 15,
                      height: 15,
                      child: SvgPicture.asset(
                        'assets/icons/icon_star.svg',
                        width: 15,
                        height: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 8,
            top: 8,
            child: HeartButton(
              size: 30,
              filled: _liked,
              onTap: () => setState(() => _liked = !_liked),
            ),
          ),
          Positioned(
            right: 8,
            top: 199,
            width: 30,
            height: 30,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => AppState.addToCart(1),
              child: SvgPicture.asset(
                'assets/icons/icon_plus_circle.svg',
                width: 30,
                height: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
