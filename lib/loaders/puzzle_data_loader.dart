import '../models/puzzle_data.dart';
import '../utils/csv_reader.dart';

class PuzzleDataLoader {
  static List<PuzzleData> _puzzles = [];

  static Future<void> loadPuzzles() async {
    try {
      final List<Map<String, String>> csvData = await CSVReader.loadCSV('assets/csv/puzzle_master.csv');
      _puzzles = csvData.map((data) => PuzzleData.fromMap(data)).toList();
      print('Loaded ${_puzzles.length} puzzles from CSV');
    } catch (e) {
      print('Error loading puzzles: $e');
      _puzzles = [];
    }
  }

  static List<PuzzleData> get puzzles => _puzzles;
  
  static PuzzleData? getPuzzleById(String id) {
    try {
      return _puzzles.firstWhere((puzzle) => puzzle.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<PuzzleData> getPuzzlesByRoomId(String roomId) {
    return _puzzles.where((puzzle) => puzzle.roomId == roomId).toList();
  }
}

