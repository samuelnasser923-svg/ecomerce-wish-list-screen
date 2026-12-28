import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/design_canvas.dart';

/// Sign up screen `9:97`: blue background, white logo, four fields and the
/// Sign up button. No status bar, no bottom link.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: kBlue,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            // Logo 12:5 – 237 x 71.1 at (97, 85).
            Positioned(
              top: 85,
              left: 0,
              right: 0,
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/logo_white.svg',
                  width: 237,
                  height: 71.1,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 203,
              child: Text(
                'Full Name',
                style: poppins(
                  size: 18,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 245,
              child: AuthField(
                controller: _nameController,
                hint: 'enter your full name',
              ),
            ),
            Positioned(
              left: 16,
              top: 341,
              child: Text(
                'Mobile Number',
                style: poppins(
                  size: 18,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 383,
              child: AuthField(
                controller: _mobileController,
                hint: 'enter your mobile no.',
              ),
            ),
            Positioned(
              left: 16,
              top: 479,
              child: Text(
                'E-mail address',
                style: poppins(
                  size: 18,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 521,
              child: AuthField(
                controller: _emailController,
                hint: 'enter your email address',
              ),
            ),
            Positioned(
              left: 16,
              top: 617,
              child: Text(
                'Password',
                style: poppins(
                  size: 18,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 659,
              child: AuthField(
                controller: _passwordController,
                hint: 'enter your password',
                obscure: true,
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 779,
              child: AuthButton(
                label: 'Sign up',
                onTap: () => openHomeAfterAuth(context),
              ),
            ),
          ],
        );
      },
    );
  }
}
