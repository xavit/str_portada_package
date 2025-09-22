import 'package:flutter/material.dart';

class Utils {
  // Screen breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1200;
  static const double largeDesktopBreakpoint = 1920;

  // Check if the device is considered as mobile based on screen width.
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1001;

  // Check if the device is a small mobile (phone)
  static bool isSmallMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <= 360;

  // Check if the device is a medium mobile
  static bool isMediumMobile(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return width > 360 && width <= mobileBreakpoint;
  }

  // Check if the device is a tablet
  static bool isTablet(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return width > mobileBreakpoint && width <= tabletBreakpoint;
  }

  // Check if the device is a desktop
  static bool isDesktop(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return width > tabletBreakpoint && width <= desktopBreakpoint;
  }

  // Check if the device is a large desktop
  static bool isLargeDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > desktopBreakpoint;

  // Check if the device is extra large desktop (4K and above)
  static bool isExtraLargeDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > largeDesktopBreakpoint;

  // Get screen width
  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  // Get screen height
  static double getScreenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Get device pixel ratio
  static double getDevicePixelRatio(BuildContext context) =>
      MediaQuery.of(context).devicePixelRatio;

  // Check if device is in landscape mode
  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  // Check if device is in portrait mode
  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  // Get responsive value based on screen size
  static T getResponsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
    T? largeDesktop,
  }) {
    if (isLargeDesktop(context) && largeDesktop != null) {
      return largeDesktop;
    } else if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    } else {
      return mobile;
    }
  }

  // Get responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isLargeDesktop(context)) {
      return const EdgeInsets.all(32.0);
    } else if (isDesktop(context)) {
      return const EdgeInsets.all(24.0);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(16.0);
    } else {
      return const EdgeInsets.all(12.0);
    }
  }

  // Get responsive margin
  static EdgeInsets getResponsiveMargin(BuildContext context) {
    if (isLargeDesktop(context)) {
      return const EdgeInsets.all(24.0);
    } else if (isDesktop(context)) {
      return const EdgeInsets.all(16.0);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(12.0);
    } else {
      return const EdgeInsets.all(8.0);
    }
  }

  // Get responsive font size
  static double getResponsiveFontSize(
    BuildContext context, {
    required double baseFontSize,
  }) {
    if (isLargeDesktop(context)) {
      return baseFontSize * 1.3;
    } else if (isDesktop(context)) {
      return baseFontSize * 1.2;
    } else if (isTablet(context)) {
      return baseFontSize * 1.1;
    } else {
      return baseFontSize;
    }
  }
}
