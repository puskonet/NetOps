enum MessageType { text, image, video, document, voice, callAudio, callVideo }

enum MessageStatus { sent, delivered, read }

class Message {
  final String id;
  final String conversationId;
  final String senderId;
  final String content;
  final MessageType type;
  final DateTime timestamp;
  final MessageStatus status;
  final String? mediaPath;
  final String? thumbnail;

  Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.content,
    required this.type,
    required this.timestamp,
    this.status = MessageStatus.sent,
    this.mediaPath,
    this.thumbnail,
  });

  bool get isSent => senderId == 'me';

  String get typeLabel {
    switch (type) {
      case MessageType.text:
        return content;
      case MessageType.image:
        return '📷 Photo';
      case MessageType.video:
        return '🎥 Video';
      case MessageType.document:
        return '📄 Document';
      case MessageType.voice:
        return '🎤 Voice message';
      case MessageType.callAudio:
        return '📞 Voice call';
      case MessageType.callVideo:
        return '📹 Video call';
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'conversationId': conversationId,
      'senderId': senderId,
      'content': content,
      'type': type.toString().split('.').last,
      'timestamp': timestamp.toIso8601String(),
      'status': status.toString().split('.').last,
      'mediaPath': mediaPath,
      'thumbnail': thumbnail,
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'],
      conversationId: map['conversationId'],
      senderId: map['senderId'],
      content: map['content'],
      type: MessageType.values.firstWhere((e) => e.toString().split('.').last == map['type']),
      timestamp: DateTime.parse(map['timestamp']),
      status: MessageStatus.values.firstWhere((e) => e.toString().split('.').last == map['status']),
      mediaPath: map['mediaPath'],
      thumbnail: map['thumbnail'],
    );
  }
}
