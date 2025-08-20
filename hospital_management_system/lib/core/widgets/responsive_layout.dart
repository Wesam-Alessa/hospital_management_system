import 'package:flutter/material.dart';
import 'package:hospital_management_system/core/utils/app_utils.dart';
import 'package:hospital_management_system/core/constants/app_constants.dart';

/// مكون أساسي لتوفير تصميم متجاوب حسب حجم الشاشة
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.desktop,
    this.tablet,
  });

  /// التحقق من نوع الجهاز
  static DeviceType getDeviceType(BuildContext context) {
    return AppUtils.getDeviceType(context);
  }

  /// التحقق إذا كان الجهاز من نوع الجوال
  static bool isMobile(BuildContext context) {
    return getDeviceType(context) == DeviceType.mobile;
  }

  /// التحقق إذا كان الجهاز من نوع التابلت
  static bool isTablet(BuildContext context) {
    return getDeviceType(context) == DeviceType.tablet;
  }

  /// التحقق إذا كان الجهاز من نوع سطح المكتب
  static bool isDesktop(BuildContext context) {
    return getDeviceType(context) == DeviceType.desktop;
  }

  /// الحصول على الحد الأقصى للعرض المتاح
  static double getMaxWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// الحصول على الحد الأقصى للارتفاع المتاح
  static double getMaxHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// الحصول على الحد الأدنى للعرض والارتفاع
  static Size getMinSize(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return Size(
      mediaQuery.size.width,
      mediaQuery.size.height,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        if (width < AppConstants.mobileBreakpoint) {
          return mobile;
        } else if (width < AppConstants.tabletBreakpoint) {
          return tablet ?? mobile;
        } else {
          return desktop;
        }
      },
    );
  }
}

/// ملف مساعد لتوفير تخطيطات مختلفة حسب حجم الشاشة
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceType deviceType) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        DeviceType deviceType;

        if (width < AppConstants.mobileBreakpoint) {
          deviceType = DeviceType.mobile;
        } else if (width < AppConstants.tabletBreakpoint) {
          deviceType = DeviceType.tablet;
        } else {
          deviceType = DeviceType.desktop;
        }

        return builder(context, deviceType);
      },
    );
  }
}

/// مكون لعرض ويدجات مختلفة حسب حجم الشاشة
class ResponsiveWidget extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveWidget({
    super.key,
    required this.mobile,
    required this.desktop,
    this.tablet,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, deviceType) {
        switch (deviceType) {
          case DeviceType.mobile:
            return mobile;
          case DeviceType.tablet:
            return tablet ?? mobile;
          case DeviceType.desktop:
            return desktop;
        }
      },
    );
  }
}

/// مكون لعرض تخطيط عمودي أو أفقيا حسب حجم الشاشة
class OrientationLayout extends StatelessWidget {
  final Widget portrait;
  final Widget landscape;

  const OrientationLayout({
    super.key,
    required this.portrait,
    required this.landscape,
  });

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.portrait) {
          return portrait;
        } else {
          return landscape;
        }
      },
    );
  }
}
