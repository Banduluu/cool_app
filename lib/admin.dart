import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'meat_module.dart';
import 'user_management_page.dart';

class AdminDashboardPage extends StatelessWidget {
  final ValueChanged<BuildContext> onSignOut;

  const AdminDashboardPage({
    super.key,
    required this.onSignOut,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      drawer: Drawer(
        child: Container(
          color: const Color(0xFF1F2A44),
          child: Column(
            children: [
              DrawerHeader(
                margin: EdgeInsets.zero,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.dashboard, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Admin',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              _DrawerItem(label: 'Dashboard', icon: Icons.home, selected: true),
              _DrawerItem(label: 'Users', icon: Icons.group, destination: const UserManagementPage()),
              _DrawerItem(label: 'User Approvals', icon: Icons.how_to_reg),
              _DrawerItem(label: 'Reports', icon: Icons.bar_chart),
              _DrawerItem(label: 'MIC Viewer', icon: Icons.visibility),
              _DrawerItem(label: 'Meat Module', icon: Icons.set_meal, destination: const MeatModulePage()),
              _DrawerItem(label: 'Daily Anti-Mortem Report', icon: Icons.receipt_long),
              _DrawerItem(label: 'Settings', icon: Icons.settings),
              const Spacer(),
              const Divider(color: Colors.white24, height: 1),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white70),
                title: const Text('Logout', style: TextStyle(color: Colors.white70)),
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  if (!context.mounted) {
                    return;
                  }
                  onSignOut(context);
                },
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF475569)),
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF475569)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Color(0xFF475569)),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFF2563EB),
                  child: Icon(Icons.person, color: Colors.white, size: 18),
                ),
                SizedBox(width: 10),
                Text(
                  '',
                  style: TextStyle(
                    color: Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 1,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Dashboard',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'A quick overview of encoded certificates, inspections, and active inspectors.',
                        style: TextStyle(fontSize: 15, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Wrap(
                        runSpacing: 16,
                        spacing: 16,
                        children: const [
                          _StatCard(
                            title: 'Total Encoded Certificates Today',
                            value: '0',
                            subtitle: 'Update: 05:04 pm',
                            color: Color(0xFFF97316),
                          ),
                          _StatCard(
                            title: 'Total Meat Heads Inspected',
                            value: '0',
                            subtitle: 'Update: 05:04 pm',
                            color: Color(0xFF22C55E),
                          ),
                          _StatCard(
                            title: 'Approved inspections',
                            value: '0',
                            subtitle: 'Update: 05:04 pm',
                            color: Color(0xFFEC4899),
                          ),
                          _StatCard(
                            title: 'Needs review or rejected',
                            value: '0',
                            subtitle: 'Update: 05:04 pm',
                            color: Color(0xFF0EA5E9),
                          ),
                          _StatCard(
                            title: 'Active Inspectors',
                            value: '2 Working / 0 Idle',
                            subtitle: 'Real-time status',
                            color: Color(0xFF7C3AED),
                          ),
                          _StatCard(
                            title: "Today's Meat Categories",
                            value: 'No data available',
                            subtitle: '',
                            color: Color(0xFF9CA3AF),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 24,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Number of Heads Per Month',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.download,
                                      size: 18,
                                      color: Color(0xFF2563EB),
                                    ),
                                    label: const Text(
                                      'Download Report',
                                      style: TextStyle(
                                        color: Color(0xFF2563EB),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Container(
                                height: 220,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Text(
                                    'Chart placeholder',
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Widget? destination;

  const _DrawerItem({
    required this.label,
    required this.icon,
    this.selected = false,
    this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: selected ? Colors.white : Colors.white70),
      title: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : Colors.white70,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      visualDensity: const VisualDensity(vertical: -1),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      selected: selected,
      selectedTileColor: Colors.white12,
      onTap: () {
        final rootNavigator = Navigator.of(context, rootNavigator: true);
        Navigator.of(context).pop();
        if (destination != null) {
          Future.microtask(() {
            rootNavigator.push(
              MaterialPageRoute(builder: (_) => destination!),
            );
          });
        }
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width >= 1200 ? 320 : (MediaQuery.of(context).size.width / 2) - 34,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [color.withValues(alpha: 0.15), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: color.withValues(alpha: 0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF334155),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
