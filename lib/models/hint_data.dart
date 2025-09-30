class HintData {
  final String id;
  final String flag;
  final String hint;
  final String answer;
  final String roomId;

  HintData({
    required this.id,
    required this.flag,
    required this.hint,
    required this.answer,
    required this.roomId,
  });

  factory HintData.fromMap(Map<String, String> map) {
    return HintData(
      id: map['id'] ?? '',
      flag: map['flag'] ?? '',
      hint: map['hint'] ?? '',
      answer: map['answer'] ?? '',
      roomId: map['roomId'] ?? '',
    );
  }
}

