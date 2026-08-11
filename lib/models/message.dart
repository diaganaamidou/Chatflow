class Message {
  final String text;
  final String time;
  final bool isMe;
  final bool isRead;

  Message({
    required this.text,
    required this.time,
    required this.isMe,
    required this.isRead,
  });
}