import 'package:flutter/material.dart';
import '../models/message.dart';
import 'package:chatflow/widgets/message_bubble.dart'; // L'import indispensable pour appeler l'ouvrier

class ChatScreen extends StatefulWidget {
  final String contactName;

  const ChatScreen({super.key, required this.contactName});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final List<Message> messages = [
    Message(text: 'Salut, ça va ?', time: '14:20', isMe: false, isRead: true),
    Message(
      text: 'Oui ça va très bien, et toi ?',
      time: '14:21',
      isMe: true,
      isRead: true,
    ),
    Message(text: 'Ça va aussi !', time: '14:22', isMe: false, isRead: true),
  ];

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  void _envoyerMessage() {
    final texte = messageController.text.trim();

    if (texte.isEmpty) {
      return;
    }

    setState(() {
      messages.add(
        Message(text: texte, time: '14:30', isMe: true, isRead: false),
      );
    });

    messageController.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.contactName),
            const Text(
              'En ligne',
              style: TextStyle(fontSize: 12, color: Colors.green),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // =========================
          // LISTE DES MESSAGES (NETTOYÉE !)
          // =========================
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];

                // Tout le gros bloc de 50 lignes de décoration est remplacé par ceci :
                return MessageBubble(message: message);
              },
            ),
          ),

          // =========================
          // ZONE DE SAISIE
          // =========================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) {
                        _envoyerMessage();
                      },
                      decoration: InputDecoration(
                        hintText: 'Écrire un message...',
                        prefixIcon: const Icon(Icons.emoji_emotions_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 24,
                    child: IconButton(
                      onPressed: _envoyerMessage,
                      icon: const Icon(Icons.send),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
