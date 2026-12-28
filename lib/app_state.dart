import 'package:flutter/foundation.dart';

/// Minimal shared state for the one product shown in the design.
///
/// The Figma file shows a single cart item (Nike Air Jordon, EGP 3,500).
/// [cartQty] keeps the quantity in sync between the details stepper, the
/// cart stepper, the trash button and the totals. 0 means the cart is empty.
class AppState {
  AppState._();

  static const int unitPrice = 3500;

  static final ValueNotifier<int> cartQty = ValueNotifier<int>(1);

  static void addToCart(int qty) {
    cartQty.value = cartQty.value + qty;
  }

  static void setCartQty(int qty) {
    cartQty.value = qty < 0 ? 0 : qty;
  }
}

/// Formats a price the way it appears in the design: `EGP 3,500`.
String formatEgp(int amount) {
  final String digits = amount.toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return 'EGP $buffer';
}
