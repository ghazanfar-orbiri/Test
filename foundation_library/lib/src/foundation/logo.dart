/// App logo image widget
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double width;
  final double height;
  final String? logo;

  const AppLogo({
    super.key,
    this.width = 100,
    this.height = 100,
    this.logo,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      logo??'packages/foundation_library/assets/images/logo.png',
      width: width,
      height: height,
    );
  }
}
