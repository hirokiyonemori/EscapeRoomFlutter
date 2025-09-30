import 'package:flutter/material.dart';

class HintConfirmationDialog extends StatelessWidget {
  final String roomName;
  final VoidCallback onConfirm;

  const HintConfirmationDialog({
    super.key,
    required this.roomName,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('ヒントを見ますか？'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('この部屋のヒントを表示しますか？'),
          const SizedBox(height: 16),
          Text(
            '部屋: $roomName',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('キャンセル'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          child: const Text('見る'),
        ),
      ],
    );
  }
}

