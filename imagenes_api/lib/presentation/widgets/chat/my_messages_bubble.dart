import 'package:flutter/material.dart';

class MyMessageBubble extends StatelessWidget {
  // 1. Declaramos la variable que recibirá el texto del mensaje
  final String messageText;

  // 2. La agregamos al constructor como requerida
  const MyMessageBubble({super.key, required this.messageText});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            // 3. Reemplazamos el texto fijo por la variable
            child: Text(
              messageText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
