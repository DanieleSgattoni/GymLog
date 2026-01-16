import 'package:flutter/material.dart';
import 'package:gym_log_refactor/theme_data.dart';

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.title,
    required this.content,
    required this.onConfirm,
    this.confirmText = "Conferma",
    this.cancelText = "Annulla",
  });

  final String title;
  final String content;
  final VoidCallback onConfirm;
  final String confirmText;
  final String cancelText;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.all(24),
      icon: Stack(
        children: [
          //Sfondo bianco dietro l'icona
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Center(child: Icon(Icons.circle, color: Colors.white, size: 32)),
          ),

          //Icona principale
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 16),
            child: Center(child: Icon(Icons.warning_rounded, color: Colors.red, size: 64)),
          ),

          //Pulsante di chiusura
          Positioned(
            right: 6,
            top: 6,
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(), 
              icon: Icon(Icons.close), 
              color: Colors.white
            )
          ),
        ]
      ),
      title: Text(title),
      content: Text(content),

      iconPadding: EdgeInsets.all(0),
      actionsPadding: EdgeInsets.only(left: 16, right: 16, bottom: 16),

      actions: [
        Row(
          children: [
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ThemeColors.inputFieldBackground,
                ),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: Text(cancelText),
              ),
            ),

            SizedBox(width: 8),

            Expanded(
              child: FilledButton(
                onPressed: () {
                  onConfirm();
                  Navigator.of(context).pop(true);
                },
                child: Text(confirmText),
              ),
            ),
          ],
        ),
      ],
    );
  }
}