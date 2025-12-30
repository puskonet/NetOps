import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'login_screen.dart';
import 'ticket_list_screen.dart';
import 'chat/chat_list_screen.dart';
import '../services/ticket_service.dart';

class HomeScreen extends StatefulWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Map<String, int> _ticketStats;

  @override
  void initState() {
    super.initState();
    _ticketStats = _getTicketStats();
  }

  List<Map<String, dynamic>> _getMenuItems() {
    switch (widget.user.role) {
      case UserRole.admin:
        return [
          {'icon': Icons.people, 'title': 'Kelola User', 'color': Colors.blue},
          {
            'icon': Icons.analytics,
            'title': 'Monitoring Sistem',
            'color': Colors.green,
          },
          {
            'icon': Icons.description,
            'title': 'Laporan',
            'color': Colors.orange,
          },
          {
            'icon': Icons.settings,
            'title': 'Pengaturan',
            'color': Colors.purple,
          },
        ];
      case UserRole.noc:
        return [
          {
            'icon': Icons.router,
            'title': 'Monitoring Jaringan',
            'color': Colors.cyan,
          },
          {
            'icon': Icons.build_circle,
            'title': 'Troubleshooting',
            'color': Colors.amber,
          },
          {
            'icon': Icons.report_problem,
            'title': 'Laporan Gangguan',
            'color': Colors.red,
          },
          {
            'icon': Icons.inventory,
            'title': 'Inventaris Perangkat',
            'color': Colors.teal,
          },
        ];
      case UserRole.teknisi:
        return [
          {
            'icon': Icons.assignment,
            'title': 'Tugas Saya',
            'color': Colors.deepOrange,
          },
          {
            'icon': Icons.trending_up,
            'title': 'Status Pekerjaan',
            'color': Colors.lightGreen,
          },
          {
            'icon': Icons.handyman,
            'title': 'Laporan Perbaikan',
            'color': Colors.blueGrey,
          },
          {
            'icon': Icons.location_on,
            'title': 'Lokasi Site',
            'color': Colors.pink,
          },
        ];
      case UserRole.cs:
        return [
          {
            'icon': Icons.support_agent,
            'title': 'Tiket Pelanggan',
            'color': Colors.indigo,
            'route': 'tickets',
          },
          {
            'icon': Icons.group,
            'title': 'Data Pelanggan',
            'color': Colors.deepPurple,
          },
          {
            'icon': Icons.chat,
            'title': 'Chat Support',
            'color': Colors.lightBlue,
            'route': 'chat',
          },
          {'icon': Icons.help, 'title': 'FAQ', 'color': Colors.lime},
        ];
    }
  }

  Map<String, int> _getTicketStats() {
    final ticketService = TicketService();
    return ticketService.getTicketStats();
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = _getMenuItems();

    Color roleColor = Colors.grey;
    switch (widget.user.role) {
      case UserRole.admin:
        roleColor = Colors.redAccent;
        break;
      case UserRole.noc:
        roleColor = Colors.blueAccent;
        break;
      case UserRole.teknisi:
        roleColor = Colors.orangeAccent;
        break;
      case UserRole.cs:
        roleColor = Colors.greenAccent;
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 35,
              fit: BoxFit.contain,
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFF0F2027)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Keluar',
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: roleColor.withValues(alpha: 0.2),
                      child: Icon(Icons.person, size: 30, color: roleColor),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.user.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: roleColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.user.roleName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Ticket Statistics
            const Text(
              'Status Tiket',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildTicketCard(
                    'Waiting',
                    _ticketStats['waiting']!,
                    Colors.orange,
                    Icons.hourglass_empty,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTicketCard(
                    'On Progress',
                    _ticketStats['progress']!,
                    Colors.blue,
                    Icons.loop,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTicketCard(
                    'Solved',
                    _ticketStats['solved']!,
                    Colors.green,
                    Icons.check_circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Menu Grid
            const Text(
              'Menu',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.3,
              ),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                final route = item['route'] as String?;
                return _buildMenuCard(
                  item['title'],
                  item['icon'],
                  item['color'],
                  () {
                    if (route == 'tickets') {
                      _navigateToScreen(context, const TicketListScreen());
                    } else if (route == 'chat') {
                      _navigateToScreen(context, const ChatListScreen());
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${item['title']} - Coming Soon'),
                        ),
                      );
                    }
                  },
                  route: route,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard(String label, int count, Color color, IconData icon) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap, {
    String? route,
  }) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: color.withValues(alpha: 0.2),
          highlightColor: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 40),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Fast custom navigation with reduced transition duration
  void _navigateToScreen(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeOutQuart;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: const Duration(
          milliseconds: 200,
        ), // Faster than default 300ms
      ),
    );
  }
}
