import 'dart:async';
import 'package:flutter/foundation.dart';

// Event types
enum SocketEventType {
  connect,
  disconnect,
  message,
  messageAck,
  messageStatus,
  typing,
  stopTyping,
}

class SocketEvent {
  final SocketEventType type;
  final Map<String, dynamic> data;

  SocketEvent(this.type, this.data);
}

class SocketService {
  // Singleton instance
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  final _eventController = StreamController<SocketEvent>.broadcast();
  Stream<SocketEvent> get events => _eventController.stream;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  // Simulate connection
  Future<void> connect() async {
    if (_isConnected) return;
    
    // Simulate network delay for connection
    await Future.delayed(const Duration(milliseconds: 800));
    _isConnected = true;
    _eventController.add(SocketEvent(SocketEventType.connect, {}));
    debugPrint('Socket Connected');
  }

  void disconnect() {
    _isConnected = false;
    _eventController.add(SocketEvent(SocketEventType.disconnect, {}));
    debugPrint('Socket Disconnected');
  }

  // Determine if a contact is "online" enough to reply
  bool _shouldAutoReply(String contactId) {
    // Only 'c1' (Budi) and 'c2' (Siti) are active for demo
    return ['c1', 'c2'].contains(contactId);
  }

  void emit(String eventName, Map<String, dynamic> data) {
    debugPrint('Socket Emitting: $eventName, Data: $data');
    if (!_isConnected) {
      debugPrint('Socket Error: Not connected');
      return;
    }

    // Simulate Server Logic based on event
    if (eventName == 'send_message') {
      _handleSendMessage(data);
    } else if (eventName == 'typing') {
      // Broadcast typing to other user (simulated)
    }
  }

  void _handleSendMessage(Map<String, dynamic> data) async {
    final messageId = data['id'];
    final content = data['content'];
    final toUserId = data['to'];

    // 1. Server ACK (Sent) - Immediate
    _eventController.add(SocketEvent(SocketEventType.messageAck, {
      'messageId': messageId,
      'status': 'sent'
    }));

    // 2. Delivered Status - Delayed
    await Future.delayed(const Duration(milliseconds: 1500));
    _eventController.add(SocketEvent(SocketEventType.messageStatus, {
      'messageId': messageId,
      'status': 'delivered'
    }));

    // 3. Read Status - Delayed further (if user is active)
    if (_shouldAutoReply(toUserId)) {
      await Future.delayed(const Duration(milliseconds: 1000));
      _eventController.add(SocketEvent(SocketEventType.messageStatus, {
        'messageId': messageId,
        'status': 'read'
      }));

      // 4. Simulate Recipient Typing
      await Future.delayed(const Duration(milliseconds: 1000));
      _eventController.add(SocketEvent(SocketEventType.typing, {
        'userId': toUserId,
        'isTyping': true
      }));

      // 5. Simulate Incoming Reply
      await Future.delayed(const Duration(milliseconds: 2500));
      _eventController.add(SocketEvent(SocketEventType.typing, {
        'userId': toUserId,
        'isTyping': false
      }));

      final replyContent = _generateAutoReply(content);
      _eventController.add(SocketEvent(SocketEventType.message, {
        'id': 'msg_${DateTime.now().millisecondsSinceEpoch}',
        'conversationId': toUserId, // Reply comes from the contact/conversation
        'senderId': toUserId,
        'content': replyContent,
        'timestamp': DateTime.now().toIso8601String(),
        'type': 'text',
        'status': 'sent'
      }));
    }
  }

  String _generateAutoReply(String incoming) {
    final lower = incoming.toLowerCase();
    if (lower.contains('halo') || lower.contains('hi') || lower.contains('pagi')) {
      return 'Halo juga! Ada yang bisa saya bantu?';
    } else if (lower.contains('kabar')) {
      return 'Kabar baik, terima kasih!';
    } else if (lower.contains('masalah') || lower.contains('error')) {
      return 'Mohon maaf atas ketidaknyamanannya. Bisa jelaskan detail masalahnya?';
    } else {
      return 'Oke, saya mengerti. Segera saya proses ya.';
    }
  }
}
