import 'package:flutter/material.dart';

import 'screens/account_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/wishlist_screen.dart';

/// Tabs of the bottom navigation bar.
enum NavTab { home, categories, wishlist, account }

Route<T> _route<T extends Object?>(Widget page) {
  return MaterialPageRoute<T>(builder: (_) => page);
}

// --- Bottom navigation tabs (replace the current tab) ----------------------

void openHome(BuildContext context) {
  Navigator.of(context).pushReplacement(_route<void>(const HomeScreen()));
}

void openCategoriesTab(BuildContext context) {
  Navigator.of(context)
      .pushReplacement(_route<void>(const CategoriesScreen()));
}

void openWishlist(BuildContext context) {
  Navigator.of(context).pushReplacement(_route<void>(const WishlistScreen()));
}

void openAccount(BuildContext context) {
  Navigator.of(context).pushReplacement(_route<void>(const AccountScreen()));
}

// --- Push screens ----------------------------------------------------------

void openProductList(BuildContext context) {
  Navigator.of(context).push(_route<void>(const ProductListScreen()));
}

void openProductDetails(BuildContext context) {
  Navigator.of(context).push(_route<void>(const ProductDetailsScreen()));
}

void openCart(BuildContext context) {
  Navigator.of(context).push(_route<void>(const CartScreen()));
}

void openSignUp(BuildContext context) {
  Navigator.of(context).push(_route<void>(const SignUpScreen()));
}

// --- Flow entry points -----------------------------------------------------

/// Splash -> sign in (replaces the splash route).
void openSignIn(BuildContext context) {
  Navigator.of(context)
      .pushReplacement(_route<void>(const SignInScreen()));
}

/// Sign in / sign up -> home, clearing the auth routes from the stack.
void openHomeAfterAuth(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    _route<void>(const HomeScreen()),
    (Route<dynamic> route) => false,
  );
}

void goBack(BuildContext context) {
  Navigator.of(context).maybePop();
}
