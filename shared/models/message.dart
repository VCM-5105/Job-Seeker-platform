class Message {
  final String messageId;
  final String from;
  final String to;
  final String text;
  final DateTime timestamp;

  Message({
    required this.messageId,
    required this.from,
    required this.to,
    required this.text,
    required this.timestamp,
  });
}
