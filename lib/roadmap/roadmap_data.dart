import 'package:template/roadmap/graph_node.dart';

final nodes = [
  GraphNode(title: "Flutter", x: 500, y: 50, connections: [1, 2]),

  GraphNode(title: "Basics of Dart", x: 300, y: 150, connections: [3]),
  GraphNode(title: "Widgets", x: 700, y: 150, connections: [4, 5]),

  GraphNode(title: "Variables", x: 250, y: 250),
  GraphNode(title: "Stateless", x: 650, y: 250),
  GraphNode(title: "Stateful", x: 750, y: 250),
];