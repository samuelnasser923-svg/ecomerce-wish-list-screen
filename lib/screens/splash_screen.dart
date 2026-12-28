import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../navigation.dart';
import '../theme.dart';

/// Splash screen `1:2`: blue background with two blurred white glows and the
/// stretched Route logo in the middle. No status bar.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2400), () {
      if (mounted) {
        openSignIn(context);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _skip() {
    _timer?.cancel();
    openSignIn(context);
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    // Logo 1:6 – box (17,383) 396x165 at 430x932. The square 2000x2000 image
    // is scaled to the box width and shifted up inside the clipped box, as
    // in the Figma image fill transform (m11 = 165/396, m12 = 0.27525).
    final double boxW = size.width - 34;
    final double boxH = 165 * boxW / 396;
    final double boxTop = (size.height - boxH) / 2;

    return Scaffold(
      backgroundColor: kBlue,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _skip,
        child: Stack(
          children: <Widget>[
            // Ellipse 12:2 – (0,-223) 430x457, white @0.4, blur 150.
            Positioned(
              top: -223,
              left: 0,
              right: 0,
              height: 457,
              child: const IgnorePointer(child: _SplashGlow()),
            ),
            // Ellipse 58:27 – (0,708) 430x457, white @0.4, blur 150.
            Positioned(
              bottom: -233,
              left: 0,
              right: 0,
              height: 457,
              child: const IgnorePointer(child: _SplashGlow()),
            ),
            Positioned(
              left: 17,
              top: boxTop,
              width: boxW,
              height: boxH,
              child: ClipRect(
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: <Widget>[
                    Positioned(
                      left: 0,
                      top: -0.27525 * boxW,
                      width: boxW,
                      height: boxW,
                      child: Image.asset(
                        'assets/images/splash_logo.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashGlow extends StatelessWidget {
  const _SplashGlow();

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(
        sigmaX: 75,
        sigmaY: 75,
        tileMode: TileMode.decal,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.4),
          borderRadius: const BorderRadius.all(Radius.elliptical(215, 228.5)),
        ),
      ),
    );
  }
}
