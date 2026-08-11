import 'package:flutter/material.dart';
import '../models/message.dart';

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
          // LISTE DES MESSAGES
          // =========================
          Expanded(
            child: ListView.builder(
              controller: scrollController,

              padding: const EdgeInsets.all(16),

              itemCount: messages.length,

              itemBuilder: (context, index) {
                final message = messages[index];

                return Align(
                  alignment: message.isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),

                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),

                    decoration: BoxDecoration(
                      color: message.isMe ? Colors.green : Colors.grey.shade300,

                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),

                        bottomLeft: Radius.circular(message.isMe ? 18 : 4),

                        bottomRight: Radius.circular(message.isMe ? 4 : 18),
                      ),
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,

                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: [
                        Flexible(
                          child: Text(
                            message.text,

                            style: TextStyle(
                              color: message.isMe ? Colors.white : Colors.black,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          message.time,

                          style: TextStyle(
                            fontSize: 11,
                            color: message.isMe
                                ? Colors.white70
                                : Colors.grey.shade700,
                          ),
                        ),

                        if (message.isMe) ...[
                          const SizedBox(width: 4),

                          Icon(
                            message.isRead ? Icons.done_all : Icons.done,

                            size: 16,

                            color: Colors.white,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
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
