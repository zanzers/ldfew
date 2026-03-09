import 'package:flutter/material.dart';
import 'package:amcen_app/common/widget/custom_shapes/curved_edges/curved_edges.dart';




class ACurveEdgesWidget extends StatelessWidget {
  const ACurveEdgesWidget({
    super.key,
    this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ACustomCurvesEdges(),
      child: child,
    );
  }
}


