class PuzzleData {
  final String id;
  final String name;
  final String condition;
  final String action;
  final String roomId;
  final double x;
  final double y;
  final String description;

  PuzzleData({
    required this.id,
    required this.name,
    required this.condition,
    required this.action,
    required this.roomId,
    required this.x,
    required this.y,
    required this.description,
  });

  factory PuzzleData.fromMap(Map<String, String> map) {
    return PuzzleData(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      condition: map['condition'] ?? '',
      action: map['action'] ?? '',
      roomId: map['roomId'] ?? '',
      x: double.tryParse(map['x'] ?? '0') ?? 0.0,
      y: double.tryParse(map['y'] ?? '0') ?? 0.0,
      description: map['description'] ?? '',
    );
  }
}

