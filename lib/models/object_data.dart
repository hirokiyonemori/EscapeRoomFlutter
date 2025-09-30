class ObjectData {
  final String id;
  final String name;
  final double x;
  final double y;
  final double width;
  final double height;
  final String condition;
  final String action;
  final String sprite;
  final String roomId;

  ObjectData({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.condition,
    required this.action,
    required this.sprite,
    required this.roomId,
  });

  factory ObjectData.fromMap(Map<String, String> map) {
    return ObjectData(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      x: double.tryParse(map['x'] ?? '0') ?? 0.0,
      y: double.tryParse(map['y'] ?? '0') ?? 0.0,
      width: double.tryParse(map['width'] ?? '0') ?? 0.0,
      height: double.tryParse(map['height'] ?? '0') ?? 0.0,
      condition: map['condition'] ?? '',
      action: map['action'] ?? '',
      sprite: map['sprite'] ?? '',
      roomId: map['roomId'] ?? '',
    );
  }
}

