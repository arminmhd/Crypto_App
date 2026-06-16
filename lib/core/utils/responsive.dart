import 'package:flutter/material.dart';

extension ResponsiveExtension on BuildContext {
  Size get screenSize => MediaQuery.sizeOf(this);
  double get width => screenSize.width;
  double get height => screenSize.height;
  bool get isSmallPhone => width < 360;
  bool get isPhone => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;
}

extension ResponsiveSize on num {
  double w(BuildContext context) {
    return (this * MediaQuery.sizeOf(context).width) / 375;
  }

  double h(BuildContext context) {
    return (this * MediaQuery.sizeOf(context).height) / 812;
  }

  double sp(BuildContext context) {
    final scale = MediaQuery.sizeOf(context).width / 375;
    return this * scale;
  }
}
