import 'package:flutter/material.dart';
import 'package:amcen_app/utils/constant/colors.dart';

class ACircularContainer extends StatelessWidget {
  const ACircularContainer({
    super.key,
    this.child,
    this.width = 600,
    this.height = 600,
    this.radius = 600,
    this.padding = 0,
    this.backgroundColor = AColors.white,
  });

  final double? width;
  final double? height;
  final double radius;
  final double padding;
  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
