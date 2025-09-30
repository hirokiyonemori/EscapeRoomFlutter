import '../models/object_data.dart';
import '../utils/csv_reader.dart';

class ObjectDataLoader {
  static List<ObjectData> _objects = [];

  static Future<void> loadObjects() async {
    try {
      final List<Map<String, String>> csvData = await CSVReader.loadCSV('assets/csv/object_data.csv');
      _objects = csvData.map((data) => ObjectData.fromMap(data)).toList();
      print('Loaded ${_objects.length} objects from CSV');
    } catch (e) {
      print('Error loading objects: $e');
      _objects = [];
    }
  }

  static List<ObjectData> get objects => _objects;
  
  static ObjectData? getObjectById(String id) {
    try {
      return _objects.firstWhere((object) => object.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<ObjectData> getObjectsByRoomId(String roomId) {
    return _objects.where((object) => object.roomId == roomId).toList();
  }
}

