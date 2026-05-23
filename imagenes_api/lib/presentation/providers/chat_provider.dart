import 'package:flutter/material.dart';
import 'package:imagenes_api/config/helpers/get_fake_store_api_answer.dart';

enum MessageSender { me, her }

class Message {
  final String text;
  final MessageSender fromWho;
  final String? imageUrl;

  Message({required this.text, required this.fromWho, this.imageUrl});
}

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();
  final getYesNoAnswer = GetYesNoAnswer();

  final List<Message> messageList = [
    Message(
      text: '¡Hola! Escribe el nombre de un producto para buscarlo.',
      fromWho: MessageSender.her,
    ),
  ];

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final newMessage = Message(text: text, fromWho: MessageSender.me);
    messageList.add(newMessage);

    // Ejecuta la búsqueda inmediata del producto enviado
    await herReply(text);

    notifyListeners();
    moveScrollToBottom();
  }

  Future<void> herReply(String query) async {
    final herMessage = await getYesNoAnswer.getAnswer(query);

    messageList.add(herMessage);
    notifyListeners();
    moveScrollToBottom();
  }

  void moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
