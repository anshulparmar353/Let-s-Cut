import 'package:flutter/material.dart';
import 'package:template/roadmap/graph_node.dart';

class GraphPainter extends CustomPainter {
  final List<GraphNode> nodes;

  GraphPainter(this.nodes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 2;

    for (int i = 0; i < nodes.length; i++) {
      final node = nodes[i];

      for (var targetIndex in node.connections) {
        final target = nodes[targetIndex];

        final start = Offset(node.x + 60, node.y + 20);
        final end = Offset(target.x, target.y + 20);

        final path = Path()
          ..moveTo(start.dx, start.dy)
          ..cubicTo(
            start.dx + 50,
            start.dy,
            end.dx - 50,
            end.dy,
            end.dx,
            end.dy,
          );

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}