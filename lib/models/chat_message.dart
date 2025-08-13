class ChatMessage {
  final String text;
  final bool isMe;
  final String? imageUrl;
  final String time;
  

  ChatMessage({required this.text, required this.isMe, this.imageUrl, required this.time});
}