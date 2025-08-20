// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:hospital_management_system/core/constants/app_constants.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppConstants.mobileBreakpoint && width < AppConstants.tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppConstants.tabletBreakpoint;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (size.width >= AppConstants.tabletBreakpoint) {
      if (desktop != null) {
        return desktop!;
      } else if (tablet != null) {
        return tablet!;
      } else {
        return mobile;
      }
    } else if (size.width >= AppConstants.mobileBreakpoint) {
      if (tablet != null) {
        return tablet!;
      } else {
        return mobile;
      }
    } else {
      return mobile;
    }
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isMobile, bool isTablet, bool isDesktop) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isTablet = ResponsiveLayout.isTablet(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return builder(context, isMobile, isTablet, isDesktop);
  }
}

class ResponsiveValue<T> {
  final T mobile;
  final T? tablet;
  final T? desktop;

  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  T getValue(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (size.width >= AppConstants.tabletBreakpoint && desktop != null) {
      return desktop!;
    } else if (size.width >= AppConstants.mobileBreakpoint && tablet != null) {
      return tablet!;
    } else {
      return mobile;
    }
  }
}

class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double? mobile;
  final double? tablet;
  final double? desktop;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveValue<double>(
      mobile: mobile ?? 16,
      tablet: tablet ?? 24,
      desktop: desktop ?? 32,
    ).getValue(context);

    return Padding(
      padding: EdgeInsets.all(padding),
      child: child,
    );
  }
}

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final double? mobileWidth;
  final double? tabletWidth;
  final double? desktopWidth;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth,
    this.mobileWidth,
    this.tabletWidth,
    this.desktopWidth,
  });

  @override
  Widget build(BuildContext context) {
    final containerWidth = ResponsiveValue<double>(
      mobile: mobileWidth ?? double.infinity,
      tablet: tabletWidth ?? 600,
      desktop: desktopWidth ?? 800,
    ).getValue(context);

    return SizedBox(
      width: maxWidth != null ? containerWidth.clamp(0, maxWidth!) : containerWidth,
      child: child,
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double mobileSpacing;
  final double tabletSpacing;
  final double desktopSpacing;
  final double mobileRunSpacing;
  final double tabletRunSpacing;
  final double desktopRunSpacing;
  final int mobileCrossAxisCount;
  final int tabletCrossAxisCount;
  final int desktopCrossAxisCount;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileSpacing = 8,
    this.tabletSpacing = 12,
    this.desktopSpacing = 16,
    this.mobileRunSpacing = 8,
    this.tabletRunSpacing = 12,
    this.desktopRunSpacing = 16,
    this.mobileCrossAxisCount = 1,
    this.tabletCrossAxisCount = 2,
    this.desktopCrossAxisCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveValue<double>(
      mobile: mobileSpacing,
      tablet: tabletSpacing,
      desktop: desktopSpacing,
    ).getValue(context);

    final runSpacing = ResponsiveValue<double>(
      mobile: mobileRunSpacing,
      tablet: tabletRunSpacing,
      desktop: desktopRunSpacing,
    ).getValue(context);

    final crossAxisCount = ResponsiveValue<int>(
      mobile: mobileCrossAxisCount,
      tablet: tabletCrossAxisCount,
      desktop: desktopCrossAxisCount,
    ).getValue(context);

    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      children: children,
    );
  }
}

class ResponsiveFlex extends StatelessWidget {
  final List<Widget> children;
  final double mobileSpacing;
  final double tabletSpacing;
  final double desktopSpacing;
  final MainAxisAlignment mobileMainAxisAlignment;
  final MainAxisAlignment tabletMainAxisAlignment;
  final MainAxisAlignment desktopMainAxisAlignment;
  final CrossAxisAlignment mobileCrossAxisAlignment;
  final CrossAxisAlignment tabletCrossAxisAlignment;
  final CrossAxisAlignment desktopCrossAxisAlignment;

  const ResponsiveFlex({
    super.key,
    required this.children,
    this.mobileSpacing = 8,
    this.tabletSpacing = 12,
    this.desktopSpacing = 16,
    this.mobileMainAxisAlignment = MainAxisAlignment.start,
    this.tabletMainAxisAlignment = MainAxisAlignment.start,
    this.desktopMainAxisAlignment = MainAxisAlignment.start,
    this.mobileCrossAxisAlignment = CrossAxisAlignment.start,
    this.tabletCrossAxisAlignment = CrossAxisAlignment.start,
    this.desktopCrossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveValue<double>(
      mobile: mobileSpacing,
      tablet: tabletSpacing,
      desktop: desktopSpacing,
    ).getValue(context);

    final mainAxisAlignment = ResponsiveValue<MainAxisAlignment>(
      mobile: mobileMainAxisAlignment,
      tablet: tabletMainAxisAlignment,
      desktop: desktopMainAxisAlignment,
    ).getValue(context);

    final crossAxisAlignment = ResponsiveValue<CrossAxisAlignment>(
      mobile: mobileCrossAxisAlignment,
      tablet: tabletCrossAxisAlignment,
      desktop: desktopCrossAxisAlignment,
    ).getValue(context);

    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: children.expand((child) => [child, SizedBox(height: spacing)]).take(children.length * 2 - 1).toList(),
    );
  }
}
