import 'package:flutter/material.dart';

class MotoGoLogo extends StatelessWidget {
  final double width;
  final double? height;
  final BoxFit fit;

  const MotoGoLogo({
    super.key,
    this.width = 180,
    this.height,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/logo/motogo_logo.png',
      width: width,
      height: height,
      fit: fit,
    );
  }
}