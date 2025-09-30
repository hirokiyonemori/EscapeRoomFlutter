import '../loaders/room_data_loader.dart';
import '../loaders/object_data_loader.dart';
import '../loaders/puzzle_data_loader.dart';
import '../loaders/hint_data_loader.dart';
import '../models/room_data.dart';
import '../models/object_data.dart';
import '../models/puzzle_data.dart';
import '../models/hint_data.dart';

class GameManager {
  static bool _isInitialized = false;
  static List<RoomData> _rooms = [];
  static List<ObjectData> _objects = [];
  static List<PuzzleData> _puzzles = [];
  static List<HintData> _hints = [];

  static Future<void> loadAllCSV() async {
    if (_isInitialized) return;

    print('Loading all CSV data...');
    
    try {
      // すべてのCSVを並列でロード
      await Future.wait([
        RoomDataLoader.loadRooms(),
        ObjectDataLoader.loadObjects(),
        PuzzleDataLoader.loadPuzzles(),
        HintDataLoader.loadHints(),
      ]);

      // データを取得
      _rooms = RoomDataLoader.rooms;
      _objects = ObjectDataLoader.objects;
      _puzzles = PuzzleDataLoader.puzzles;
      _hints = HintDataLoader.hints;

      _isInitialized = true;
      print('All CSV data loaded successfully!');
      print('Rooms: ${_rooms.length}');
      print('Objects: ${_objects.length}');
      print('Puzzles: ${_puzzles.length}');
      print('Hints: ${_hints.length}');
    } catch (e) {
      print('Error loading CSV data: $e');
    }
  }

  // Getters
  static List<RoomData> get rooms => _rooms;
  static List<ObjectData> get objects => _objects;
  static List<PuzzleData> get puzzles => _puzzles;
  static List<HintData> get hints => _hints;

  // Room methods
  static RoomData? getRoomById(String id) {
    return _rooms.where((room) => room.id == id).isNotEmpty 
        ? _rooms.firstWhere((room) => room.id == id)
        : null;
  }

  // Object methods
  static List<ObjectData> getObjectsByRoomId(String roomId) {
    return _objects.where((object) => object.roomId == roomId).toList();
  }

  // Puzzle methods
  static List<PuzzleData> getPuzzlesByRoomId(String roomId) {
    return _puzzles.where((puzzle) => puzzle.roomId == roomId).toList();
  }

  // Hint methods
  static List<HintData> getHintsByFlag(String flag) {
    return _hints.where((hint) => hint.flag == flag).toList();
  }

  static List<HintData> getHintsByRoomId(String roomId) {
    return _hints.where((hint) => hint.roomId == roomId).toList();
  }

  // Utility methods
  static bool get isInitialized => _isInitialized;
  
  static void reset() {
    _isInitialized = false;
    _rooms.clear();
    _objects.clear();
    _puzzles.clear();
    _hints.clear();
  }
}

