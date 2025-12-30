import 'contact_model.dart';
import 'message_model.dart';

class Conversation {
  final String id;
  final Contact contact;
  final Message? lastMessage;
  final DateTime timestamp;
  final int unreadCount;

  Conversation({
    required this.id,
    required this.contact,
    this.lastMessage,
    required this.timestamp,
    this.unreadCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'contactId': contact.id,
      'timestamp': timestamp.toIso8601String(),
      'unreadCount': unreadCount,
    };
  }
}
