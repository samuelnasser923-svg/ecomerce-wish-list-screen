import 'package:flutter/material.dart';

import '../models.dart';
import '../navigation.dart';
import '../theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/design_canvas.dart';
import '../widgets/search_header.dart';
import '../widgets/status_bar.dart';

/// Categories screens: `601:775` (Men's Fashion) and `564:542`
/// (Women's Fashion). Selecting "Women's Fashion" / "Men's Fashion" in the
/// sidebar switches between the two.
class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, this.initialGender = Gender.men});

  final Gender initialGender;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Gender _gender = widget.initialGender;

  void _select(Gender gender) {
    if (gender != _gender) {
      setState(() => _gender = gender);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DesignCanvas(
      background: Colors.white,
      builder: (BuildContext context, double w, double h) {
        return Stack(
          children: <Widget>[
            // Sidebar (16,157) 137 x 724.
            Positioned(
              left: 16,
              top: 157,
              width: 137,
              height: 724,
              child: _Sidebar(gender: _gender, onSelect: _select),
            ),
            // Right content column: title, banner and the 3x3 tile grid.
            Positioned(
              left: 177,
              top: 157,
              right: 16,
              child: _CategoriesContent(gender: _gender),
            ),
            ...buildSearchHeader(context),
            const Positioned(top: 0, left: 0, right: 0, child: FigmaStatusBar()),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavBar(active: NavTab.categories),
            ),
          ],
        );
      },
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.gender, required this.onSelect});

  final Gender gender;
  final ValueChanged<Gender> onSelect;

  @override
  Widget build(BuildContext context) {
    final bool men = gender == Gender.men;
    final bool women = gender == Gender.women;
    final double selectedTop = men ? 0 : 66;

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        // Sidebar background Frame 28 / Frame 29.
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              color: kSidebarBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kBlueA30, width: 1),
            ),
          ),
        ),
        // Selected white box (137 x 82).
        Positioned(
          left: 0,
          top: selectedTop,
          width: 137,
          height: 82,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // Blue indicator bar (7 x 72 at x = 5).
        Positioned(
          left: 5,
          top: selectedTop + 5,
          width: 7,
          height: 72,
          child: Container(
            decoration: BoxDecoration(
              color: kBlue,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        // Items (positions relative to the sidebar top-left).
        Positioned(
          left: men ? 17 : 7,
          top: 32,
          child: _sidebarLabel('Men’s Fashion'),
        ),
        if (women)
          Positioned(
            left: 17,
            top: 89,
            child: _sidebarLabel('Women’s \nFashion'),
          )
        else
          Positioned(
            left: 7,
            top: 98,
            child: _sidebarLabel('Women’s Fashion'),
          ),
        Positioned(left: 7, top: 164, child: _sidebarLabel('Skincare')),
        Positioned(left: 8, top: 230, child: _sidebarLabel('Beauty')),
        if (women)
          Positioned(left: 8, top: 296, child: _sidebarLabel('Headphones')),
        Positioned(left: 8, top: 362, child: _sidebarLabel('Cameras')),
        Positioned(
          left: 8,
          top: 428,
          child: _sidebarLabel('Laptops &\nElectronics'),
        ),
        Positioned(left: 8, top: 512, child: _sidebarLabel('Baby & Toys')),
        // Tap areas for the two categories that exist in the design.
        Positioned(
          left: 0,
          top: 0,
          width: 137,
          height: 82,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => onSelect(Gender.men),
          ),
        ),
        Positioned(
          left: 0,
          top: 66,
          width: 137,
          height: 82,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => onSelect(Gender.women),
          ),
        ),
      ],
    );
  }

  Widget _sidebarLabel(String text) {
    return Text(
      text,
      style: poppins(size: 14, weight: FontWeight.w500, color: kDark),
    );
  }
}

class _CategoriesContent extends StatelessWidget {
  const _CategoriesContent({required this.gender});

  final Gender gender;

  @override
  Widget build(BuildContext context) {
    final bool men = gender == Gender.men;
    final List<SubCategory> tiles = men ? kMenSubCategories : kWomenSubCategories;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        // 3 columns with a 13px gutter; 70.33 wide at the 430px design width.
        const double gutter = 13;
        final double tile = (width - 2 * gutter) / 3;

        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: 0,
              top: 0,
              child: Text(
                men ? 'Men’s Fashion' : 'Women’s Fashion',
                style: poppins(size: 14, weight: FontWeight.w500),
              ),
            ),
            Positioned(
              left: 0,
              top: 34,
              width: width,
              height: 94,
              child: _CategoryBanner(gender: gender),
            ),
            for (int i = 0; i < tiles.length; i++) ...<Widget>[
              Positioned(
                left: (i % 3) * (tile + gutter),
                top: 148 + (i ~/ 3) * 112,
                width: tile,
                height: tile,
                child: _Tile(category: tiles[i]),
              ),
              Positioned(
                left: (i % 3) * (tile + gutter),
                top: 148 + (i ~/ 3) * 112 + tile + 8,
                width: tile,
                child: Text(
                  tiles[i].label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: poppins(size: 12),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CategoryBanner extends StatelessWidget {
  const _CategoryBanner({required this.gender});

  final Gender gender;

  @override
  Widget build(BuildContext context) {
    final bool men = gender == Gender.men;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        children: <Widget>[
          const Positioned.fill(child: ColoredBox(color: kCategoryBannerBg)),
          Positioned.fill(
            child: Opacity(
              opacity: 0.8,
              child: Image.asset(
                men
                    ? 'assets/images/men_banner.jpg'
                    : 'assets/images/women_banner.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 8,
            child: Text(
              men ? 'Men’s\nFashion' : 'Women’s\nFashion',
              style: poppins(
                size: 16,
                weight: FontWeight.w600,
                lineHeight: men ? 20 : 18,
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: men ? 56 : 52,
            width: 97,
            height: 30,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => openProductList(context),
              child: Container(
                decoration: BoxDecoration(
                  color: kBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 14,
                      top: 6,
                      child: Text(
                        'Shop Now',
                        style: poppins(size: 12, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.category});

  final SubCategory category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => openProductList(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: kBlueA30, width: 1),
            image: DecorationImage(
              image: AssetImage(category.image),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
