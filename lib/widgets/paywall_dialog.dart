import 'package:flutter/material.dart';

import 'parent_gate_dialog.dart';

class PaywallDialog extends StatelessWidget {
  const PaywallDialog({
    super.key,
    required this.title,
    required this.description,
    required this.priceText,
    required this.parentGateTitle,
    required this.parentGateBody,
    required this.answerHint,
    required this.continueText,
    required this.cancelText,
    required this.errorText,
    required this.restoreText,
    required this.buyText,
    required this.oneTimePurchaseText,
    required this.onRestore,
    required this.onPurchase,
  });

  final String title;
  final String description;
  final String priceText;
  final String parentGateTitle;
  final String parentGateBody;
  final String answerHint;
  final String continueText;
  final String cancelText;
  final String errorText;
  final String restoreText;
  final String buyText;
  final String oneTimePurchaseText;
  final Future<void> Function() onRestore;
  final Future<void> Function() onPurchase;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(description),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4CC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$priceText • $oneTimePurchaseText',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3A3A5A),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () async {
            await onRestore();
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: Text(restoreText),
        ),
        FilledButton(
          onPressed: () async {
            final allowed = await showDialog<bool>(
                  context: context,
                  builder: (_) => ParentGateDialog(
                    title: parentGateTitle,
                    body: parentGateBody,
                    answerHint: answerHint,
                    continueText: continueText,
                    cancelText: cancelText,
                    errorText: errorText,
                  ),
                ) ??
                false;
            if (!allowed) {
              return;
            }
            await onPurchase();
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: Text(buyText),
        ),
      ],
    );
  }
}
