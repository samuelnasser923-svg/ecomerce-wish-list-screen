import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../navigation.dart';
import '../theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/design_canvas.dart';
import '../widgets/status_bar.dart';

class _AccountFieldData {
  const _AccountFieldData(this.label, this.value);

  final String label;
  final String value;
}

/// Account screen `835:523`: welcome text, e-mail address and five editable
/// fields with an edit icon. Bottom navigation with "Account" active.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  static const List<_AccountFieldData> _fields = <_AccountFieldData>[
    _AccountFieldData('Your full name', 'Mohamed Mohamed Nabil'),
    _AccountFieldData('Your E-mail', 'mohamed.N@gmail.com'),
    _AccountFieldData('Your password', '**********************'),
    _AccountFieldData('Your mobile number', '01122118855'),
    _AccountFieldData('Your Address', '6th October, street 11.....'),
  ];

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: SizedBox(
                  height: math.max(h, 770),
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        left: 16,
                        top: 50,
                        width: 66,
                        height: 22,
                        child: SvgPicture.asset(
                          'assets/icons/logo_header.svg',
                          width: 66,
                          height: 22,
                        ),
                      ),
                      Positioned(
                        left: 16,
                        top: 96,
                        child: Text(
                          'Welcome, Mohamed',
                          style: poppins(size: 18, weight: FontWeight.w500),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        top: 122,
                        child: Text(
                          'mohamed.N@gmail.com',
                          style: poppins(
                            size: 14,
                            weight: FontWeight.w500,
                            color: kDarkA60,
                          ),
                        ),
                      ),
                      for (int i = 0; i < _fields.length; i++) ...<Widget>[
                        Positioned(
                          left: 16,
                          top: 180 + i * 112,
                          child: Text(
                            _fields[i].label,
                            style: poppins(size: 18, weight: FontWeight.w500),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          top: 214 + i * 112,
                          height: 54,
                          child: _AccountField(initialValue: _fields[i].value),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: FigmaStatusBar()),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavBar(active: NavTab.account),
            ),
          ],
        );
      },
    );
  }
}

class _AccountField extends StatefulWidget {
  const _AccountField({required this.initialValue});

  final String initialValue;

  @override
  State<_AccountField> createState() => _AccountFieldState();
}

class _AccountFieldState extends State<_AccountField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: kBlueA30, width: 1),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                maxLines: 1,
                cursorColor: kBlue,
                style: poppins(size: 14, weight: FontWeight.w500),
                decoration: const InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _focusNode.requestFocus(),
              child: SvgPicture.asset(
                'assets/icons/icon_edit.svg',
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
