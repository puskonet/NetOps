import 'package:flutter/material.dart';
import '../models/ticket_model.dart';

class TicketDetailScreen extends StatelessWidget {
  final Ticket ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  Color _getPriorityColor(TicketPriority priority) {
    switch (priority) {
      case TicketPriority.low:
        return Colors.green;
      case TicketPriority.medium:
        return Colors.orange;
      case TicketPriority.high:
        return Colors.deepOrange;
      case TicketPriority.critical:
        return Colors.red;
    }
  }

  Color _getStatusColor(TicketStatus status) {
    switch (status) {
      case TicketStatus.waiting:
        return Colors.orange;
      case TicketStatus.progress:
        return Colors.blue;
      case TicketStatus.solved:
        return Colors.green;
    }
  }

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ticket.id, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0F2027),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _getStatusColor(ticket.status),
                    _getStatusColor(ticket.status).withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      ticket.statusLabel,
                      style: TextStyle(
                        color: _getStatusColor(ticket.status),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ticket.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Info Tiket
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Tiket',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    Icons.description,
                    'Deskripsi',
                    ticket.description,
                    isDescription: true,
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    Icons.priority_high,
                    'Prioritas',
                    ticket.priorityLabel,
                    color: _getPriorityColor(ticket.priority),
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    Icons.person_outline,
                    'Ditugaskan ke',
                    ticket.assignedTo,
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    Icons.access_time,
                    'Dibuat',
                    _formatDateTime(ticket.createdAt),
                  ),
                  if (ticket.resolvedAt != null) ...[
                    const Divider(height: 24),
                    _buildInfoRow(
                      Icons.check_circle,
                      'Diselesaikan',
                      _formatDateTime(ticket.resolvedAt!),
                      color: Colors.green,
                    ),
                  ],
                  const SizedBox(height: 24),

                  // Info Customer
                  const Text(
                    'Informasi Pelanggan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    Icons.business,
                    'Nama Pelanggan',
                    ticket.customer,
                  ),
                  if (ticket.contactInfo != null) ...[
                    const Divider(height: 24),
                    _buildInfoRow(Icons.phone, 'Kontak', ticket.contactInfo!),
                  ],

                  // Action Buttons
                  if (ticket.status != TicketStatus.solved) ...[
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Fitur update status - Coming Soon',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.update),
                        label: const Text('Update Status'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    bool isDescription = false,
    Color? color,
  }) {
    return Row(
      crossAxisAlignment: isDescription
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: color ?? Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
