import 'package:flutter/painting.dart';

/// Category screens that exist in the Figma file.
enum Gender { men, women }

/// Card used in the horizontal rows of the Home screen.
class HomeProduct {
  final String image;
  final String title;
  final String price;

  /// e.g. `Review (4.8)` – used by the 211px cards.
  final String? reviewLine;

  /// e.g. `(4.3)` – used by the 235px "Smart Watch" cards.
  final String? rating;

  /// Struck-through old price (235px cards only).
  final String? oldPrice;

  const HomeProduct({
    required this.image,
    required this.title,
    required this.price,
    this.reviewLine,
    this.rating,
    this.oldPrice,
  });

  bool get tall => rating != null;
}

/// Card used in the 2-column Product List grid.
class GridProduct {
  final String image;
  final String currentPrice;
  final String oldPrice;
  final String rating;

  const GridProduct({
    required this.image,
    required this.currentPrice,
    required this.oldPrice,
    required this.rating,
  });
}

/// Card used on the Wishlist screen.
class WishItem {
  final String image;
  final String title;
  final String colorText;
  final Color dotColor;
  final String currentPrice;
  final String oldPrice;

  /// X position (relative to the card) of the old price / strike line.
  final double oldPriceX;
  final double strikeX;

  const WishItem({
    required this.image,
    required this.title,
    required this.colorText,
    required this.dotColor,
    required this.currentPrice,
    required this.oldPrice,
    required this.oldPriceX,
    required this.strikeX,
  });
}

/// Square tile + label used in the Men's / Women's category grids.
class SubCategory {
  final String image;
  final String label;

  const SubCategory(this.image, this.label);
}

const String kNikeTitle = 'Nike Air Jordon\nNike shoes flexible for wo..';
const String kWatchTitle = 'Xiaomi Redmi\nWatch 2 Lite 5ATM ....';

const List<HomeProduct> kHomeAppliances = <HomeProduct>[
  HomeProduct(
    image: 'assets/images/prod_washing_machine.jpg',
    title: 'Washing Machine',
    price: 'EGP 9000',
    reviewLine: 'Review (4.8)',
  ),
  HomeProduct(
    image: 'assets/images/prod_new_cooker.jpg',
    title: 'New Cooker',
    price: 'EGP 8000',
    reviewLine: 'Review (4.7)',
  ),
  HomeProduct(
    image: 'assets/images/prod_steam_iron.jpg',
    title: 'Steam Iron',
    price: 'EGP 2000',
    reviewLine: 'Review (4.8)',
  ),
];

const List<HomeProduct> kNewArrivals = <HomeProduct>[
  HomeProduct(
    image: 'assets/images/prod_makeup_palette.jpg',
    title: 'Makeup Palleted',
    price: 'EGP 3000',
    reviewLine: 'Review (4.8)',
  ),
  HomeProduct(
    image: 'assets/images/prod_makeup_brushes.jpg',
    title: 'Makeup Brushes',
    price: 'EGP 1000',
    reviewLine: 'Review (4.8)',
  ),
  HomeProduct(
    image: 'assets/images/prod_red_rouge.jpg',
    title: 'Red Rouge',
    price: 'EGP 200',
    reviewLine: 'Review (4.8)',
  ),
];

const List<HomeProduct> kSmartWatches = <HomeProduct>[
  HomeProduct(
    image: 'assets/images/prod_watch_1.jpg',
    title: kWatchTitle,
    price: 'EGP 1,800',
    oldPrice: '2000 EGP',
    rating: '(4.3)',
  ),
  HomeProduct(
    image: 'assets/images/prod_watch_2.jpg',
    title: kWatchTitle,
    price: 'EGP 1,500',
    oldPrice: '2000 EGP',
    rating: '(4.8)',
  ),
  HomeProduct(
    image: 'assets/images/prod_watch_3.jpg',
    title: kWatchTitle,
    price: 'EGP 1000',
    oldPrice: '2000 EGP',
    rating: '(4.3)',
  ),
];

const List<GridProduct> kGridProducts = <GridProduct>[
  GridProduct(
    image: 'assets/images/product_1.jpg',
    currentPrice: 'EGP 1,200',
    oldPrice: '2000 EGP',
    rating: '(4.6)',
  ),
  GridProduct(
    image: 'assets/images/product_2.jpg',
    currentPrice: 'EGP 1,100',
    oldPrice: '1,500 EGP',
    rating: '(4.5)',
  ),
  GridProduct(
    image: 'assets/images/product_3.jpg',
    currentPrice: 'EGP 1,000',
    oldPrice: '1,300 EGP',
    rating: '(4.8)',
  ),
  GridProduct(
    image: 'assets/images/product_4.jpg',
    currentPrice: 'EGP 1,500',
    oldPrice: '2000 EGP',
    rating: '(4.8)',
  ),
  GridProduct(
    image: 'assets/images/product_5.jpg',
    currentPrice: 'EGP 1,800',
    oldPrice: '2,100 EGP',
    rating: '(4.2)',
  ),
  GridProduct(
    image: 'assets/images/product_6.jpg',
    currentPrice: 'EGP 1,900',
    oldPrice: '2,500 EGP',
    rating: '(3.8)',
  ),
];

const List<WishItem> kWishlistItems = <WishItem>[
  WishItem(
    image: 'assets/images/wishlist_1.jpg',
    title: 'Nike Air Jordon',
    colorText: 'Black color',
    dotColor: Color(0xFF484848),
    currentPrice: 'EGP 1,200',
    oldPrice: 'EGP 1,500',
    oldPriceX: 218,
    strikeX: 218,
  ),
  WishItem(
    image: 'assets/images/wishlist_2.jpg',
    title: 'Tall Cotton Dress',
    colorText: 'Orange color',
    dotColor: Color(0xFFF89209),
    currentPrice: 'EGP 600',
    oldPrice: 'EGP 750',
    oldPriceX: 209,
    strikeX: 206,
  ),
  WishItem(
    image: 'assets/images/wishlist_3.jpg',
    title: 'GUESS Women’s',
    colorText: 'Gold Watch',
    dotColor: Color(0xFFFBE1C8),
    currentPrice: 'EGP 1,200',
    oldPrice: 'EGP 1,500',
    oldPriceX: 218,
    strikeX: 218,
  ),
];

const List<SubCategory> kMenSubCategories = <SubCategory>[
  SubCategory('assets/images/men_tshirts.jpg', 'T-shirts'),
  SubCategory('assets/images/men_shorts.jpg', 'Shorts'),
  SubCategory('assets/images/men_jeans.jpg', 'Jeans'),
  SubCategory('assets/images/men_pants.jpg', 'Pants'),
  SubCategory('assets/images/men_footwear.jpg', 'Footwear'),
  SubCategory('assets/images/men_suits.jpg', 'Suits'),
  SubCategory('assets/images/men_watches.jpg', 'Watches'),
  SubCategory('assets/images/men_bags.jpg', 'Bags'),
  SubCategory('assets/images/men_eyewears.jpg', 'Eyewears'),
];

const List<SubCategory> kWomenSubCategories = <SubCategory>[
  SubCategory('assets/images/women_dresses.jpg', 'Dresses'),
  SubCategory('assets/images/women_jeans.jpg', 'Jeans'),
  SubCategory('assets/images/women_skirts.jpg', 'skirts'),
  SubCategory('assets/images/women_pijamas.jpg', 'pijamas'),
  SubCategory('assets/images/women_bags.jpg', 'Bags'),
  SubCategory('assets/images/women_tshirts.jpg', 'T-shirts'),
  SubCategory('assets/images/women_footwear.jpg', 'Footwear'),
  SubCategory('assets/images/women_eyewear.jpg', 'Eyewear'),
  SubCategory('assets/images/women_watches.jpg', 'Watches'),
];
