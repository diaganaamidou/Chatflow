import 'package:flutter/material.dart';
import '../models/message.dart';

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe
          ? Alignment.centerRight
          : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.only(
          bottom: 10,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),

        constraints: BoxConstraints(
          maxWidth:
              MediaQuery.of(context).size.width * 0.75,
        ),

        decoration: BoxDecoration(
          color: message.isMe
              ? Colors.green
              : Colors.grey.shade300,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),

            bottomLeft: Radius.circular(
              message.isMe ? 18 : 4,
            ),

            bottomRight: Radius.circular(
              message.isMe ? 4 : 18,
            ),
          ),
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment.end,

          children: [

            Flexible(
              child: Text(
                message.text,

                style: TextStyle(
                  color: message.isMe
                      ? Colors.white
                      : Colors.black,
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
                message.isRead
                    ? Icons.done_all
                    : Icons.done,

                size: 16,

                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}