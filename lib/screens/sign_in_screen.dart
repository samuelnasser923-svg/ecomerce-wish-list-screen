import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/design_canvas.dart';

/// Sign in screen. The main flow uses the dark variant (`14:47`); the light
/// variant (`514:13`) from the components area is available via [light].
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, this.light = false});

  final bool light;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool light = widget.light;
    final Color fg = light ? kBlue : Colors.white;

    return DesignCanvas(
      background: light ? Colors.white : kBlue,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            // Logo 14:76 / 514:42 – 237 x 71.1 at (97, 91).
            Positioned(
              top: 91,
              left: 0,
              right: 0,
              child: Center(
                child: SvgPicture.asset(
                  light
                      ? 'assets/icons/logo_blue.svg'
                      : 'assets/icons/logo_white.svg',
                  width: 237,
                  height: 71.1,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 249,
              child: Text(
                'Welcome Back To Route',
                style: poppins(
                  size: 24,
                  weight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 275,
              child: Text(
                'Please sign in with your mail',
                style: poppins(
                  size: 16,
                  weight: FontWeight.w300,
                  color: fg,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 333,
              child: Text(
                'User Name',
                style: poppins(size: 18, weight: FontWeight.w500, color: fg),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 375,
              child: AuthField(
                controller: _nameController,
                hint: 'enter your name',
                light: light,
              ),
            ),
            Positioned(
              left: 16,
              top: 471,
              child: Text(
                'Password',
                style: poppins(size: 18, weight: FontWeight.w500, color: fg),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 513,
              child: AuthField(
                controller: _passwordController,
                hint: 'enter your password',
                obscure: true,
                light: light,
              ),
            ),
            Positioned(
              right: 15,
              top: 593,
              child: Text(
                'Forgot password',
                style: poppins(size: 18, color: fg),
              ),
            ),
            // Login button Frame 4 (17, 667) 398 x 64.
            Positioned(
              left: 17,
              right: 15,
              top: 667,
              child: AuthButton(
                label: 'Login',
                light: light,
                onTap: () => openHomeAfterAuth(context),
              ),
            ),
            Positioned(
              top: 763,
              left: 0,
              right: 0,
              child: Center(
                child: Text.rich(
                  TextSpan(
                    style: poppins(
                      size: 18,
                      weight: FontWeight.w500,
                      color: fg,
                    ),
                    children: <InlineSpan>[
                      const TextSpan(text: 'Don’t have an account? '),
                      TextSpan(
                        text: 'Create Account',
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => openSignUp(context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
