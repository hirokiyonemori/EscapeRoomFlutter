class RoomData {
  final String id;
  final String name;
  final String image;
  final String description;

  RoomData({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
  });

  factory RoomData.fromMap(Map<String, String> map) {
    return RoomData(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      description: map['description'] ?? '',
    );
  }
}

