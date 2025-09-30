import '../models/hint_data.dart';
import '../utils/csv_reader.dart';

class HintDataLoader {
  static List<HintData> _hints = [];

  static Future<void> loadHints() async {
    try {
      final List<Map<String, String>> csvData = await CSVReader.loadCSV('assets/csv/hint_master.csv');
      _hints = csvData.map((data) => HintData.fromMap(data)).toList();
      print('Loaded ${_hints.length} hints from CSV');
    } catch (e) {
      print('Error loading hints: $e');
      _hints = [];
    }
  }

  static List<HintData> get hints => _hints;
  
  static HintData? getHintById(String id) {
    try {
      return _hints.firstWhere((hint) => hint.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<HintData> getHintsByFlag(String flag) {
    return _hints.where((hint) => hint.flag == flag).toList();
  }

  static List<HintData> getHintsByRoomId(String roomId) {
    return _hints.where((hint) => hint.roomId == roomId).toList();
  }
}

