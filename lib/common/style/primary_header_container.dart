import 'package:flutter/material.dart';
import 'package:amcen_app/common/widget/custom_shapes/containers/circular_container.dart';
import 'package:amcen_app/common/widget/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:amcen_app/utils/constant/colors.dart';


class APrimaryHeaderContainer extends StatelessWidget {
  const APrimaryHeaderContainer({
    super.key,
    required this.child,
    this.height = 400,
    });

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ACurveEdgesWidget(
      child: Container(
        color: AColors.primaryColor,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned(
                top: -150,
                right: -250,
                child: ACircularContainer(
                  backgroundColor: AColors.white.withOpacity(0.1),
                ),
              ),
              Positioned(
                top: 100,
                right: -300,
                child: ACircularContainer(
                  backgroundColor: AColors.white.withOpacity(0.1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



