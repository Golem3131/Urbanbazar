import 'package:flutter/material.dart';

import 'curved_edges.dart';
class UrbanBazarCurvedEdgeWidget extends StatelessWidget {
  const UrbanBazarCurvedEdgeWidget({
    super.key, this.child,
  });
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: UrbanBazarCustomCurvedEdges(),
      child: child,
    );
  }
}