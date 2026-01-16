import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/complaint_provider.dart';
import '../../providers/attendance_provider.dart';
import '../../services/auth_service.dart';
import '../../widgets/status_badge.dart';

class EmployeeHomeScreen extends StatefulWidget {
  const EmployeeHomeScreen({super.key});

  @override
  State<EmployeeHomeScreen> createState() => _EmployeeHomeScreenState();
}

class _EmployeeHomeScreenState extends State<EmployeeHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<AuthService>(context, listen: false).currentUser;
      if (user != null) {
        Provider.of<ComplaintProvider>(
          context,
          listen: false,
        ).fetchComplaints(employeeId: user.id);
        Provider.of<AttendanceProvider>(
          context,
          listen: false,
        ).fetchAttendance(employeeId: user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final complaintProvider = Provider.of<ComplaintProvider>(context);
    final attendanceProvider = Provider.of<AttendanceProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome Employee',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return Row(
                  children: [
                    _buildSummaryCard(
                      context,
                      title: 'Total Complaints',
                      value: complaintProvider.complaints.length.toString(),
                      icon: Icons.assignment,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 16),
                    _buildSummaryCard(
                      context,
                      title: 'Pending',
                      value: complaintProvider.pendingComplaints.length
                          .toString(),
                      icon: Icons.pending_actions,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 16),
                    _buildSummaryCard(
                      context,
                      title: 'Attendance',
                      value:
                          '${attendanceProvider.attendanceRecords.length} Days',
                      icon: Icons.calendar_today,
                      color: Colors.green,
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    Row(
                      children: [
                        _buildSummaryCard(
                          context,
                          title: 'Total Complaints',
                          value: complaintProvider.complaints.length.toString(),
                          icon: Icons.assignment,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 16),
                        _buildSummaryCard(
                          context,
                          title: 'Pending',
                          value: complaintProvider.pendingComplaints.length
                              .toString(),
                          icon: Icons.pending_actions,
                          color: Colors.orange,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildSummaryCard(
                          context,
                          title: 'Attendance',
                          value:
                              '${attendanceProvider.attendanceRecords.length} Days',
                          icon: Icons.calendar_today,
                          color: Colors.green,
                        ),
                        const Spacer(), // Empty space to balance 3rd item
                      ],
                    ),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 32),
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: complaintProvider.complaints.take(5).length,
              itemBuilder: (context, index) {
                final complaint = complaintProvider.complaints[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[200],
                      child: const Icon(Icons.report, color: Colors.grey),
                    ),
                    title: Text(complaint.title),
                    subtitle: Text(
                      complaint.createdAt.toString().split(' ')[0],
                    ),
                    trailing: StatusBadge(status: complaint.status),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 16),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(title, style: TextStyle(color: Colors.grey[600])),
            ],
          ),
        ),
      ),
    );
  }
}
