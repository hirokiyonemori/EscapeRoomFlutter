import 'package:flutter/material.dart';
import '../managers/game_manager.dart';
import '../models/hint_data.dart';

class HintDialog extends StatefulWidget {
  final String roomId;
  final String currentFlag;

  const HintDialog({
    super.key,
    required this.roomId,
    required this.currentFlag,
  });

  @override
  State<HintDialog> createState() => _HintDialogState();
}

class _HintDialogState extends State<HintDialog> {
  bool showHint = false;
  bool showAnswer = false;

  @override
  Widget build(BuildContext context) {
    final hints = GameManager.getHintsByFlag(widget.currentFlag);
    final roomHints = GameManager.getHintsByRoomId(widget.roomId);
    
    // フラグに基づくヒントを優先、なければ部屋のヒントを表示
    final List<HintData> displayHints = hints.isNotEmpty ? hints : roomHints;

    return Dialog(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'ヒント',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            if (displayHints.isEmpty)
              const Text('利用可能なヒントがありません')
            else if (!showHint)
              Column(
                children: [
                  const Icon(Icons.help_outline, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    'ヒントを表示するには「ヒントを見る」ボタンを押してください',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              )
            else
              ...displayHints.map((hint) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ヒント:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(hint.hint),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  if (showAnswer) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '答え:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[800],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(hint.answer),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              )),
            
            const SizedBox(height: 16),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (!showHint)
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        showHint = true;
                      });
                    },
                    icon: const Icon(Icons.help_outline),
                    label: const Text('ヒントを見る'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                  )
                else if (!showAnswer)
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        showAnswer = true;
                      });
                    },
                    icon: const Icon(Icons.visibility),
                    label: const Text('答えを見る'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  )
                else
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        showAnswer = false;
                      });
                    },
                    icon: const Icon(Icons.visibility_off),
                    label: const Text('答えを隠す'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('閉じる'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
