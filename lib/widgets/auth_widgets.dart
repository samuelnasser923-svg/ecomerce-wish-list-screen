import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme.dart';

/// Rounded white input used on the Sign In and Sign Up screens.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.light = false,
  });

  final TextEditingController controller;
  final String hint;
  final bool obscure;

  /// Light variant of the sign in screen (blue text + blue border).
  final bool light;

  @override
  Widget build(BuildContext context) {
    final Color textColor = light ? kBlue : kBlackA70;
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: light ? Border.all(color: kBlue, width: 1) : null,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 16, right: obscure ? 4 : 16),
              child: TextField(
                controller: controller,
                obscureText: obscure,
                obscuringCharacter: '•',
                maxLines: 1,
                cursorColor: light ? kBlue : kDark,
                style: poppins(
                  size: 18,
                  weight: FontWeight.w300,
                  color: textColor,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  hintText: hint,
                  hintStyle: poppins(
                    size: 18,
                    weight: FontWeight.w300,
                    color: textColor,
                  ),
                ),
              ),
            ),
          ),
          if (obscure)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: SvgPicture.asset(
                light
                    ? 'assets/icons/icon_eye_hide_light.svg'
                    : 'assets/icons/icon_eye_hide.svg',
                width: 24,
                height: 24,
              ),
            ),
        ],
      ),
    );
  }
}

/// White rounded primary button (Login / Sign up).
class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.label,
    required this.onTap,
    this.light = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 64,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: light ? Border.all(color: kBlue, width: 1) : null,
        ),
        child: Text(
          label,
          style: poppins(size: 20, weight: FontWeight.w600, color: kBlue),
        ),
      ),
    );
  }
}
