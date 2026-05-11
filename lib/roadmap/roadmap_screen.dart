import 'package:flutter/material.dart';
import 'package:template/roadmap/graph_painter.dart';
import 'package:template/roadmap/node_widget.dart';
import 'package:template/roadmap/roadmap_data.dart';

class RoadmapGraphScreen extends StatelessWidget {
  const RoadmapGraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: InteractiveViewer(
        constrained: false,
        boundaryMargin: const EdgeInsets.all(500),
        minScale: 0.3,
        maxScale: 3,
        child: SizedBox(
          width: 1200,
          height: 2000,
          child: Stack(
            children: [
              CustomPaint(
                size: const Size(1200, 2000),
                painter: GraphPainter(nodes),
              ),

              ...nodes.map((node) => Positioned(
                    left: node.x,
                    top: node.y,
                    child: NodeWidget(title: node.title),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}