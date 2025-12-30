enum TicketStatus { waiting, progress, solved }

enum TicketPriority { low, medium, high, critical }

class Ticket {
  final String id;
  final String title;
  final String description;
  final TicketStatus status;
  final TicketPriority priority;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final String assignedTo;
  final String customer;
  final String? contactInfo;

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.resolvedAt,
    required this.assignedTo,
    required this.customer,
    this.contactInfo,
  });

  String get statusLabel {
    switch (status) {
      case TicketStatus.waiting:
        return 'Waiting';
      case TicketStatus.progress:
        return 'On Progress';
      case TicketStatus.solved:
        return 'Solved';
    }
  }

  String get priorityLabel {
    switch (priority) {
      case TicketPriority.low:
        return 'Low';
      case TicketPriority.medium:
        return 'Medium';
      case TicketPriority.high:
        return 'High';
      case TicketPriority.critical:
        return 'Critical';
    }
  }
}
