import '../models/contact_model.dart';
import '../models/conversation_model.dart';
import '../models/message_model.dart';
import 'socket_service.dart';
import 'dart:async';

class ChatService {
  final SocketService _socketService = SocketService();
  
  // Streams for UI
  final _messageController = StreamController<Message>.broadcast();
  Stream<Message> get messageStream => _messageController.stream;

  final _typingController = StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get typingStream => _typingController.stream;

  // Mock contacts
  static final List<Contact> _contacts = [
    Contact(
      id: 'c1',
      name: 'Pelanggan A (ID: 12345)',
      phone: '+62 812-3456-7890',
      status: 'Komplain Internet Mati',
      lastSeen: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    Contact(
      id: 'c2',
      name: 'Pelanggan B (ID: 67890)',
      phone: '+62 821-9876-5432',
      status: 'Tanya Paket Upgrade',
      lastSeen: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Contact(
      id: 'c3',
      name: 'Pelanggan C (ID: 11223)',
      phone: '+62 856-1234-5678',
      status: 'Gangguan Intermiten',
      lastSeen: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    Contact(
      id: 'c4',
      name: 'Pelanggan D (ID: 44556)',
      phone: '+62 877-2468-1357',
      status: 'Menunggu Teknisi',
      lastSeen: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Contact(
      id: 'c5',
      name: 'Pelanggan E (ID: 99887)',
      phone: '+62 813-5555-6666',
      status: 'Tagihan Bermasalah',
      lastSeen: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  // Mock messages
  static final Map<String, List<Message>> _messagesByConversation = {
    'c1': [
      Message(
        id: 'm1',
        conversationId: 'c1',
        senderId: 'c1',
        content: 'Halo, ada masalah dengan koneksi internet saya',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
      ),
      Message(
        id: 'm2',
        conversationId: 'c1',
        senderId: 'me',
        content: 'Baik, saya akan cek. Bisa kirim screenshot error nya?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: -5)),
        status: MessageStatus.read,
      ),
      Message(
        id: 'm3',
        conversationId: 'c1',
        senderId: 'c1',
        content: 'Screenshot error',
        type: MessageType.image,
        timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 50)),
        mediaPath: 'assets/images/logo.png',
        status: MessageStatus.read,
      ),
      Message(
        id: 'm4',
        conversationId: 'c1',
        senderId: 'me',
        content: 'Terima kasih. Akan saya bantu troubleshoot sekarang',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        status: MessageStatus.read,
      ),
    ],
    'c2': [
      Message(
        id: 'm5',
        conversationId: 'c2',
        senderId: 'c2',
        content: 'Selamat pagi, mau tanya tentang paket upgrade',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        status: MessageStatus.read,
      ),
      Message(
        id: 'm6',
        conversationId: 'c2',
        senderId: 'me',
        content: 'Pagi! Silakan, mau upgrade ke paket berapa?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 55)),
        status: MessageStatus.read,
      ),
    ],
    'c3': [
      Message(
        id: 'm7',
        conversationId: 'c3',
        senderId: 'me',
        content: 'Halo Pak Ahmad, bagaimana koneksi internetnya hari ini?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
        status: MessageStatus.read,
      ),
    ],
  };

  ChatService() {
    _initSocket();
  }

  void _initSocket() {
    _socketService.connect();
    _socketService.events.listen(_handleSocketEvent);
  }

  void _handleSocketEvent(SocketEvent event) {
    switch (event.type) {
      case SocketEventType.messageAck:
        _updateMessageStatus(event.data['messageId'], MessageStatus.sent);
        break;
      case SocketEventType.messageStatus:
        final status = event.data['status'] == 'read' 
            ? MessageStatus.read 
            : MessageStatus.delivered;
        _updateMessageStatus(event.data['messageId'], status);
        break;
      case SocketEventType.typing:
        _typingController.add(event.data);
        break;
      case SocketEventType.message:
        _handleIncomingMessage(event.data);
        break;
      default:
        break;
    }
  }

  void _updateMessageStatus(String messageId, MessageStatus status) {
    // Determine conversation ID from message ID... 
    // Since our mock data structure makes this hard, we'll iterate
    // internal optimization: efficient lookup would be better
    for (var messages in _messagesByConversation.values) {
      final index = messages.indexWhere((m) => m.id == messageId);
      if (index != -1) {
        final oldMsg = messages[index];
        final newMsg = Message(
          id: oldMsg.id,
          conversationId: oldMsg.conversationId,
          senderId: oldMsg.senderId,
          content: oldMsg.content,
          type: oldMsg.type,
          timestamp: oldMsg.timestamp,
          status: status,
          mediaPath: oldMsg.mediaPath,
          thumbnail: oldMsg.thumbnail,
        );
        messages[index] = newMsg;
        _messageController.add(newMsg); // Notify UI
        return;
      }
    }
  }

  void _handleIncomingMessage(Map<String, dynamic> data) {
    final conversationId = data['conversationId'];
    
    final newMessage = Message(
      id: data['id'],
      conversationId: conversationId,
      senderId: data['senderId'],
      content: data['content'],
      type: MessageType.values.firstWhere((e) => e.toString().split('.').last == data['type'], orElse: () => MessageType.text),
      timestamp: DateTime.parse(data['timestamp']),
      status: MessageStatus.read, // Incoming messages are unread... wait, logic? 
      // Status for incoming message is usually not 'read' by ME yet.
      // But for display purposes, incoming message doesn't utilize 'status' checkmark.
    );

    if (_messagesByConversation[conversationId] == null) {
      _messagesByConversation[conversationId] = [];
    }
    _messagesByConversation[conversationId]!.add(newMessage);
    _messageController.add(newMessage);
  }

  List<Contact> getContacts() {
    return _contacts;
  }

  Contact? getContactById(String id) {
    try {
      return _contacts.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Conversation> getConversations() {
    List<Conversation> conversations = [];
    
    for (var contact in _contacts.take(3)) {
      final messages = _messagesByConversation[contact.id] ?? [];
      final lastMessage = messages.isNotEmpty ? messages.last : null;
      
      // Calculate unread count dynamically
      final unreadCount = messages.where((msg) => 
        msg.senderId != 'me' && msg.status != MessageStatus.read
      ).length;
      
      conversations.add(Conversation(
        id: contact.id,
        contact: contact,
        lastMessage: lastMessage,
        timestamp: lastMessage?.timestamp ?? DateTime.now(),
        unreadCount: unreadCount,
      ));
    }
    
    conversations.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return conversations;
  }

  List<Message> getMessages(String conversationId) {
    return _messagesByConversation[conversationId] ?? [];
  }

  // Mark all received messages as read
  void markMessagesAsRead(String conversationId) {
    final messages = _messagesByConversation[conversationId];
    if (messages == null) return;
    
    for (var i = 0; i < messages.length; i++) {
      // Mark received messages (not sent by me) as read
      if (messages[i].senderId != 'me' && messages[i].status != MessageStatus.read) {
        final updatedMessage = Message(
          id: messages[i].id,
          conversationId: messages[i].conversationId,
          senderId: messages[i].senderId,
          content: messages[i].content,
          type: messages[i].type,
          timestamp: messages[i].timestamp,
          status: MessageStatus.read,
          mediaPath: messages[i].mediaPath,
          thumbnail: messages[i].thumbnail,
        );
        messages[i] = updatedMessage;
      }
    }
  }

  Future<void> sendMessage(String conversationId, String content, MessageType type, {String? mediaPath}) async {
    final messageId = 'm${DateTime.now().millisecondsSinceEpoch}';
    final newMessage = Message(
      id: messageId,
      conversationId: conversationId,
      senderId: 'me',
      content: content,
      type: type,
      timestamp: DateTime.now(),
      status: MessageStatus.sent, // Initial status
      mediaPath: mediaPath,
    );
    
    if (_messagesByConversation[conversationId] == null) {
      _messagesByConversation[conversationId] = [];
    }
    _messagesByConversation[conversationId]!.add(newMessage);
    _messageController.add(newMessage);

    // Emit to socket
    _socketService.emit('send_message', {
      'id': messageId,
      'to': conversationId,
      'content': content,
      'type': type.toString().split('.').last,
      'mediaPath': mediaPath,
    });
  }

  void dispose() {
    _messageController.close();
    _typingController.close();
    _socketService.disconnect();
  }
}
