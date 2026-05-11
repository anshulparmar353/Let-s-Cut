class GraphNode {
  final String title;
  final double x;
  final double y;
  final List<int> connections; // indexes of connected nodes

  GraphNode({
    required this.title,
    required this.x,
    required this.y,
    this.connections = const [],
  });
}
