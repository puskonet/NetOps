class Contact {
  final String id;
  final String name;
  final String phone;
  final String? avatar;
  final String status;
  final DateTime? lastSeen;

  Contact({
    required this.id,
    required this.name,
    required this.phone,
    this.avatar,
    this.status = 'Hey there! I am using NetOps Chat',
    this.lastSeen,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'avatar': avatar,
      'status': status,
      'lastSeen': lastSeen?.toIso8601String(),
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      avatar: map['avatar'],
      status: map['status'] ?? 'Hey there! I am using NetOps Chat',
      lastSeen: map['lastSeen'] != null ? DateTime.parse(map['lastSeen']) : null,
    );
  }
}
