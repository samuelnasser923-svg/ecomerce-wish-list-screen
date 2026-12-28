import 'package:flutter/material.dart';

typedef DesignCanvasBuilder = Widget Function(
  BuildContext context,
  double width,
  double height,
);

/// Gives every screen a canvas that is exactly one viewport big, so the
/// screens can position their elements with the Figma coordinates.
///
/// The canvas lives inside a [SingleChildScrollView] so that, when the
/// on-screen keyboard shrinks the viewport, the form can still be scrolled
/// instead of overflowing.
class DesignCanvas extends StatelessWidget {
  const DesignCanvas({
    super.key,
    required this.background,
    required this.builder,
  });

  final Color background;
  final DesignCanvasBuilder builder;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: background,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: builder(context, size.width, size.height),
        ),
      ),
    );
  }
}
