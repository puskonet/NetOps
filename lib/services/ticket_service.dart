import '../models/ticket_model.dart';

class TicketService {
  // Mock ticket data
  static final List<Ticket> _tickets = [
    Ticket(
      id: 'TKT-001',
      title: 'Internet lambat di area Bandung',
      description:
          'Pelanggan melaporkan kecepatan internet sangat lambat sejak kemarin malam. Speed test menunjukkan hanya 5 Mbps dari paket 100 Mbps.',
      status: TicketStatus.waiting,
      priority: TicketPriority.high,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      assignedTo: 'Teknisi A',
      customer: 'PT. Maju Jaya',
      contactInfo: '0812-3456-7890',
    ),
    Ticket(
      id: 'TKT-002',
      title: 'Koneksi terputus-putus',
      description:
          'Koneksi internet sering putus setiap 10-15 menit. Perlu dilakukan troubleshooting pada router pelanggan.',
      status: TicketStatus.progress,
      priority: TicketPriority.critical,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      assignedTo: 'NOC Team',
      customer: 'CV. Berkah Abadi',
      contactInfo: '0821-9876-5432',
    ),
    Ticket(
      id: 'TKT-003',
      title: 'Permintaan upgrade paket',
      description:
          'Pelanggan ingin upgrade dari paket 50 Mbps ke 100 Mbps. Sudah dikonfirmasi dengan tim sales.',
      status: TicketStatus.solved,
      priority: TicketPriority.low,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      resolvedAt: DateTime.now().subtract(const Duration(days: 1)),
      assignedTo: 'CS Team',
      customer: 'Bapak Ahmad',
      contactInfo: '0856-1234-5678',
    ),
    Ticket(
      id: 'TKT-004',
      title: 'Gangguan jaringan area Jakarta Selatan',
      description:
          'Terdapat gangguan pada node utama yang menyebabkan beberapa pelanggan kehilangan koneksi. Tim teknis sedang menangani.',
      status: TicketStatus.progress,
      priority: TicketPriority.critical,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      assignedTo: 'NOC Supervisor',
      customer: 'Multiple Customers',
    ),
    Ticket(
      id: 'TKT-005',
      title: 'Request instalasi baru',
      description:
          'Pelanggan baru meminta instalasi paket 200 Mbps di area Tangerang.',
      status: TicketStatus.waiting,
      priority: TicketPriority.medium,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      assignedTo: 'Tim Instalasi',
      customer: 'Ibu Siti',
      contactInfo: '0877-2468-1357',
    ),
    Ticket(
      id: 'TKT-006',
      title: 'Billing tidak sesuai',
      description:
          'Pelanggan komplain tagihan bulan ini lebih tinggi dari biasanya. Perlu dicek sistem billing.',
      status: TicketStatus.progress,
      priority: TicketPriority.medium,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      assignedTo: 'Finance Team',
      customer: 'PT. Sejahtera',
      contactInfo: '0813-5555-6666',
    ),
    Ticket(
      id: 'TKT-007',
      title: 'Modem rusak',
      description:
          'Modem pelanggan tidak menyala. Sudah dilakukan restart berkali-kali tetapi tetap mati.',
      status: TicketStatus.waiting,
      priority: TicketPriority.high,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      assignedTo: 'Teknisi B',
      customer: 'Bapak Budi',
      contactInfo: '0822-7777-8888',
    ),
    Ticket(
      id: 'TKT-008',
      title: 'Relokasi perangkat',
      description:
          'Pelanggan pindah kantor dan meminta relokasi perangkat ke alamat baru.',
      status: TicketStatus.solved,
      priority: TicketPriority.medium,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      resolvedAt: DateTime.now().subtract(const Duration(hours: 12)),
      assignedTo: 'Tim Instalasi',
      customer: 'CV. Mandiri',
    ),
    Ticket(
      id: 'TKT-009',
      title: 'IP Public tidak bisa diakses',
      description:
          'Pelanggan dengan paket IP Public tidak bisa mengakses server mereka dari luar.',
      status: TicketStatus.progress,
      priority: TicketPriority.high,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      assignedTo: 'NOC Team',
      customer: 'PT. Digital Prima',
      contactInfo: '0811-3333-4444',
    ),
    Ticket(
      id: 'TKT-010',
      title: 'Permintaan invoice',
      description:
          'Pelanggan meminta invoice pembayaran 3 bulan terakhir untuk keperluan administrasi.',
      status: TicketStatus.solved,
      priority: TicketPriority.low,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      resolvedAt: DateTime.now().subtract(const Duration(hours: 6)),
      assignedTo: 'CS Team',
      customer: 'Ibu Lisa',
      contactInfo: '0856-9999-0000',
    ),
  ];

  List<Ticket> getAllTickets() {
    return _tickets;
  }

  Ticket? getTicketById(String id) {
    try {
      return _tickets.firstWhere((ticket) => ticket.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Ticket> getTicketsByStatus(TicketStatus status) {
    return _tickets.where((ticket) => ticket.status == status).toList();
  }

  Map<String, int> getTicketStats() {
    return {
      'waiting': _tickets.where((t) => t.status == TicketStatus.waiting).length,
      'progress': _tickets
          .where((t) => t.status == TicketStatus.progress)
          .length,
      'solved': _tickets.where((t) => t.status == TicketStatus.solved).length,
    };
  }
}
