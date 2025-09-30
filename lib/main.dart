import 'package:flutter/material.dart';
import 'managers/game_manager.dart';
import 'managers/flag_manager.dart';
import 'models/room_data.dart';
import 'widgets/hint_dialog.dart';
import 'widgets/hint_confirmation_dialog.dart';

void main() {
  runApp(const EscapeRoomApp());
}

class EscapeRoomApp extends StatelessWidget {
  const EscapeRoomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const RoomNavigator(),
    );
  }
}

class RoomNavigator extends StatefulWidget {
  const RoomNavigator({super.key});

  @override
  State<RoomNavigator> createState() => _RoomNavigatorState();
}

class _RoomNavigatorState extends State<RoomNavigator> {
  int currentRoomIndex = 0;
  bool isLoading = true;
  List<RoomData> rooms = [];
  String currentFlag = 'always'; // デフォルトフラグ

  @override
  void initState() {
    super.initState();
    _loadGameData();
    _initializeFlags();
  }

  void _initializeFlags() {
    // デフォルトでいくつかのフラグをアクティブにする
    FlagManager.activateFlag('flag1');
    FlagManager.activateFlag('flag2');
    FlagManager.activateFlag('flag3');
  }

  Future<void> _loadGameData() async {
    await GameManager.loadAllCSV();
    setState(() {
      rooms = GameManager.rooms;
      isLoading = false;
    });
  }

  void moveLeft() {
    if (currentRoomIndex > 0) {
      setState(() {
        currentRoomIndex--;
      });
    }
  }

  void moveRight() {
    if (currentRoomIndex < rooms.length - 1) {
      setState(() {
        currentRoomIndex++;
      });
    }
  }

  void _showHintDialog() {
    showDialog(
      context: context,
      builder: (context) => HintConfirmationDialog(
        roomName: rooms[currentRoomIndex].name,
        onConfirm: () {
          showDialog(
            context: context,
            builder: (context) => HintDialog(
              roomId: rooms[currentRoomIndex].id,
              currentFlag: currentFlag,
            ),
          );
        },
      ),
    );
  }

  void _changeFlag(String flag) {
    setState(() {
      currentFlag = flag;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (rooms.isEmpty) {
      return const Scaffold(
        body: Center(
          child: Text('No rooms available'),
        ),
      );
    }

    final room = rooms[currentRoomIndex];
    final roomObjects = GameManager.getObjectsByRoomId(room.id);
    final roomPuzzles = GameManager.getPuzzlesByRoomId(room.id);

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Center(
            child: Image.asset(
              room.image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.grey[300],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.image_not_supported, size: 64),
                        Text('Image not found: ${room.image}'),
                        Text('Room: ${room.name}'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Room info overlay
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    room.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    room.description,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  Text(
                    'Objects: ${roomObjects.length}, Puzzles: ${roomPuzzles.length}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),

          // Navigation arrows
          Positioned(
            left: 20,
            top: MediaQuery.of(context).size.height / 2 - 40,
            child: IconButton(
              icon: const Icon(Icons.arrow_left, size: 64),
              onPressed: currentRoomIndex > 0 ? moveLeft : null,
            ),
          ),
          Positioned(
            right: 20,
            top: MediaQuery.of(context).size.height / 2 - 40,
            child: IconButton(
              icon: const Icon(Icons.arrow_right, size: 64),
              onPressed: currentRoomIndex < rooms.length - 1 ? moveRight : null,
            ),
          ),

          // Hint button
          Positioned(
            top: 50,
            right: 20,
            child: FloatingActionButton(
              onPressed: _showHintDialog,
              backgroundColor: Colors.blue[600],
              child: const Icon(Icons.help_outline, color: Colors.white),
            ),
          ),

          // Flag selector
          Positioned(
            bottom: 120,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'フラグ選択:',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        'always',
                        'flag1',
                        'flag2',
                        'flag3',
                      ].map((flag) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(flag),
                          selected: currentFlag == flag,
                          onSelected: (selected) {
                            if (selected) _changeFlag(flag);
                          },
                          selectedColor: Colors.blue[300],
                          checkmarkColor: Colors.white,
                        ),
                      )).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Room counter
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${currentRoomIndex + 1} / ${rooms.length}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}