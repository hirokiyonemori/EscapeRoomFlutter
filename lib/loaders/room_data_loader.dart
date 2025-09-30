import '../models/room_data.dart';
import '../utils/csv_reader.dart';

class RoomDataLoader {
  static List<RoomData> _rooms = [];

  static Future<void> loadRooms() async {
    try {
      final List<Map<String, String>> csvData = await CSVReader.loadCSV('assets/csv/room_data.csv');
      _rooms = csvData.map((data) => RoomData.fromMap(data)).toList();
      print('Loaded ${_rooms.length} rooms from CSV');
    } catch (e) {
      print('Error loading rooms: $e');
      _rooms = [];
    }
  }

  static List<RoomData> get rooms => _rooms;
  
  static RoomData? getRoomById(String id) {
    try {
      return _rooms.firstWhere((room) => room.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<RoomData> getRoomsByRoomId(String roomId) {
    return _rooms.where((room) => room.id == roomId).toList();
  }
}

