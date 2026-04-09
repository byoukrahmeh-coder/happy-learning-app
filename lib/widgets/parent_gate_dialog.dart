import 'dart:math';

import 'package:flutter/material.dart';

class ParentGateDialog extends StatefulWidget {
  const ParentGateDialog({
    super.key,
    required this.title,
    required this.body,
    required this.answerHint,
    required this.continueText,
    required this.cancelText,
    required this.errorText,
  });

  final String title;
  final String body;
  final String answerHint;
  final String continueText;
  final String cancelText;
  final String errorText;

  @override
  State<ParentGateDialog> createState() => _ParentGateDialogState();
}

class _ParentGateDialogState extends State<ParentGateDialog> {
  late final int _a;
  late final int _b;
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    final random = Random();
    _a = random.nextInt(4) + 2;
    _b = random.nextInt(4) + 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.body),
          const SizedBox(height: 16),
          Text(
            '$_a + $_b = ?',
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: widget.answerHint,
              errorText: _error,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(widget.cancelText),
        ),
        FilledButton(
          onPressed: () {
            final answer = int.tryParse(_controller.text.trim());
            if (answer == _a + _b) {
              Navigator.of(context).pop(true);
              return;
            }
            setState(() {
              _error = widget.errorText;
            });
          },
          child: Text(widget.continueText),
        ),
      ],
    );
  }
}
