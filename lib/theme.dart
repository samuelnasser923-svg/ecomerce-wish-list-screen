import 'package:flutter/material.dart';

/// Colors pulled from the Figma "Route E-Commerce App" file.
const Color kBlue = Color(0xFF004182);
const Color kDark = Color(0xFF06004F);
const Color kWhite = Color(0xFFFFFFFF);

/// #004182 @ 0.3 (cards / field borders).
const Color kBlueA30 = Color(0x4D004182);

/// #004182 @ 0.6 (old prices, strikes).
const Color kBlueA60 = Color(0x99004182);

/// #06004f @ 0.6 (secondary text).
const Color kDarkA60 = Color(0x9906004F);

/// #000000 @ 0.7 (placeholders on dark sign in / sign up).
const Color kBlackA70 = Color(0xB3000000);

const Color kSidebarBg = Color(0xFFEDF1F5);
const Color kNikeBannerBg = Color(0xFF84BFE1);
const Color kCategoryBannerBg = Color(0xFFF0F0F0);

const Color kWhiteA70 = Color(0xB3FFFFFF);

/// Poppins text style with the Figma defaults (18px line height, -0.165 ls).
TextStyle poppins({
  double size = 14,
  FontWeight weight = FontWeight.w400,
  Color color = kDark,
  double lineHeight = 18,
  double letterSpacing = -0.165,
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: 'Poppins',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: lineHeight / size,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: letterSpacing,
    decoration: decoration,
  );
}

const double kScreenWidth = 430;
const double kScreenHeight = 932;
const double kStatusBarHeight = 44;
const double kBottomNavHeight = 56;

/// Standard horizontal screen padding used across the design.
const double kHPad = 16;
