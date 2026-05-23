import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <-- Activa el .watch
import 'package:imagenes_api/presentation/providers/chat_provider.dart'; // <-- Activa ChatProvider y MessageSender
import 'package:imagenes_api/presentation/widgets/chat/her_messages_bubble.dart';
import 'package:imagenes_api/presentation/widgets/chat/my_messages_bubble.dart';
import 'package:imagenes_api/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(backgroundImage: AssetImage('images/logo.png')),
        ),
        title: const Text(
          'PWT - Parcial 3',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: false,
      ),
      body: const _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView();

  @override
  Widget build(BuildContext context) {
    // Escuchamos el estado del proveedor
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromWho == MessageSender.her)
                      ? HerMessageBubble(
                          messageText: message.text,
                          imageUrl: message.imageUrl,
                        )
                      : MyMessageBubble(messageText: message.text);
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 4.0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: MessageFieldBox(
                      onValue: (value) => chatProvider.sendMessage(value),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
