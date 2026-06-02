import 'package:flutter/material.dart';

/// Ekran o'lchamlari uchun breakpoint'lar (Material Design 3 ga yaqin).
class Breakpoints {
  Breakpoints._();

  /// < 600  → telefon (kompakt)
  static const double mobile = 600;

  /// 600–1024 → planshet / kichik oyna (o'rta)
  static const double tablet = 1024;

  /// Forma va kontent uchun maksimal kenglik (Windows/keng ekranda
  /// kontent cheksiz cho'zilib ketmasligi uchun markazlashtiriladi).
  static const double maxContentWidth = 720;

  /// Keng ekranda ikki ustunli "master-detail" uchun chegara.
  static const double wideContent = 900;
}

enum ScreenSize { mobile, tablet, desktop }

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  ScreenSize get screenSize {
    final w = screenWidth;
    if (w < Breakpoints.mobile) return ScreenSize.mobile;
    if (w < Breakpoints.tablet) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  bool get isMobile => screenSize == ScreenSize.mobile;
  bool get isTablet => screenSize == ScreenSize.tablet;
  bool get isDesktop => screenSize == ScreenSize.desktop;

  /// Telefon bo'lmagan (keng) ekran — Windows yoki planshet.
  bool get isWide => screenWidth >= Breakpoints.mobile;

  /// Ekran o'lchamiga qarab gorizontal padding.
  double get pagePadding {
    if (isMobile) return 16;
    if (isTablet) return 24;
    return 32;
  }

  /// GridView uchun ustunlar soni (kartochka kengligiga asoslangan).
  int gridColumns({double minTileWidth = 180, int max = 4}) {
    final usable = screenWidth - pagePadding * 2;
    final count = (usable / minTileWidth).floor().clamp(1, max);
    return count;
  }
}

/// Scrollable kontent yoki formani keng ekranlarda markazlashtirib,
/// maksimal kenglik bilan cheklaydigan o'rab oluvchi widget.
///
/// Telefonda — to'liq kenglik. Windows/planshetda — markazda, ixcham.
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final Alignment alignment;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = Breakpoints.maxContentWidth,
    this.padding,
    this.alignment = Alignment.topCenter,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }
}

/// Bir nechta kartochka/element uchun moslashuvchan grid.
/// Element kengligiga qarab ustunlar sonini avtomatik tanlaydi.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double minTileWidth;
  final double spacing;
  final double childAspectRatio;
  final int maxColumns;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minTileWidth = 200,
    this.spacing = 12,
    this.childAspectRatio = 1.6,
    this.maxColumns = 4,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns =
            (width / minTileWidth).floor().clamp(1, maxColumns);
        return GridView.count(
          crossAxisCount: columns,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: childAspectRatio,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: children,
        );
      },
    );
  }
}
