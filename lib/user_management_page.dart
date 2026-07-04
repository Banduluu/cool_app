import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserManagementPage extends StatelessWidget {
  const UserManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const _HeaderBar(userName: 'Vincent Dipasupil'),
              const SizedBox(height: 24),
              const _SearchRow(
                onSearch: null,
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                    child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                      stream: FirebaseFirestore.instance.collection('users').snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              'Failed to load users: ${snapshot.error}',
                              style: const TextStyle(color: Color(0xFFB91C1C)),
                              textAlign: TextAlign.center,
                            ),
                          );
                        }

                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        final rows = snapshot.data?.docs
                                .map(_UserRow.fromDoc)
                                .where((user) => user.displayName.isNotEmpty || user.email.isNotEmpty)
                                .toList() ??
                            <_UserRow>[];

                        if (rows.isEmpty) {
                          return const Center(
                            child: Text(
                              'No users found in Firebase.',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 15,
                              ),
                            ),
                          );
                        }

                        return SizedBox.expand(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'Total users: ${rows.length}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF64748B),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: DataTable(
                                      headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
                                      dataRowMinHeight: 52,
                                      dataRowMaxHeight: 68,
                                      dividerThickness: 0.8,
                                      columns: const [
                                        DataColumn(label: Text('NAME')),
                                        DataColumn(label: Text('USERNAME')),
                                        DataColumn(label: Text('ROLE')),
                                        DataColumn(label: Text('BRANCH')),
                                        DataColumn(label: Text('STATUS')),
                                        DataColumn(label: Text('CREATED')),
                                        DataColumn(label: Text('ACTIONS')),
                                      ],
                                      rows: rows
                                          .map(
                                            (user) => DataRow(
                                              cells: [
                                                DataCell(Text(user.displayName)),
                                                DataCell(Text(user.email)),
                                                DataCell(Text(user.role)),
                                                DataCell(Text(user.branch)),
                                                DataCell(
                                                  _StatusChip(status: user.status),
                                                ),
                                                DataCell(Text(user.createdLabel)),
                                                DataCell(
                                                  Row(
                                                    children: [
                                                      _ActionButton(
                                                        label: 'Deactivate',
                                                        backgroundColor: const Color(0xFFF1F5F9),
                                                        textColor: const Color(0xFF334155),
                                                        onPressed: () {},
                                                      ),
                                                      const SizedBox(width: 10),
                                                      _ActionButton(
                                                        label: 'Delete',
                                                        backgroundColor: const Color(0xFFEF4444),
                                                        textColor: Colors.white,
                                                        onPressed: () {},
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                          .toList(),
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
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

class _HeaderBar extends StatelessWidget {
  final String userName;

  const _HeaderBar({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'User Management',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          Text(
            userName,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchRow extends StatelessWidget {
  final VoidCallback? onSearch;

  const _SearchRow({required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: 300,
          height: 34,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search users...',
              hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 34,
          width: 42,
          child: ElevatedButton(
            onPressed: onSearch,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              backgroundColor: const Color(0xFF3B82F6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child: const Icon(Icons.search, size: 18, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2FE),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Color(0xFF2563EB),
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 14),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _UserRow {
  final String displayName;
  final String email;
  final String role;
  final String branch;
  final String status;
  final String createdLabel;

  const _UserRow({
    required this.displayName,
    required this.email,
    required this.role,
    required this.branch,
    required this.status,
    required this.createdLabel,
  });

  factory _UserRow.fromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final timestamp = data['createdAt'];

    return _UserRow(
      displayName: (data['fullName'] ?? data['displayName'] ?? doc.id).toString(),
      email: (data['email'] ?? doc.id).toString(),
      role: (data['role'] ?? 'Unknown').toString(),
      branch: (data['organization'] ?? 'Lipa City Slaughterhouse').toString(),
      status: (data['status'] ?? 'Active').toString(),
      createdLabel: timestamp is Timestamp
          ? _formatDate(timestamp)
          : (data['createdAt'] ?? '—').toString(),
    );
  }

  static String _formatDate(Timestamp timestamp) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final date = timestamp.toDate();
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}