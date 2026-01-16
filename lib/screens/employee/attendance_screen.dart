import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/attendance_provider.dart';
import '../../services/auth_service.dart';
import '../../widgets/status_badge.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Component State for button behavior and display
  bool _isCheckedIn = false;
  bool _isCheckedOut = false;
  DateTime? _checkInTime;
  DateTime? _checkOutTime;

  @override
  Widget build(BuildContext context) {
    // We still use provider for the history list, but buttons are local state controlled
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    final user = Provider.of<AuthService>(context).currentUser;
    final dateFormatter = DateFormat('MMM dd, yyyy');
    final timeFormatter = DateFormat('hh:mm a');

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Attendance', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),

          // Top Section: Controls and Today's Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Side: Status Display
              Expanded(
                flex: 1,
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Status",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (_checkInTime != null) ...[
                          _buildStatusRow(
                            icon: Icons.login,
                            color: Colors.green,
                            label: "Checked In",
                            time: _checkInTime!,
                            dateFormatter: dateFormatter,
                            timeFormatter: timeFormatter,
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (_checkOutTime != null) ...[
                          _buildStatusRow(
                            icon: Icons.logout,
                            color: Colors.red,
                            label: "Checked Out",
                            time: _checkOutTime!,
                            dateFormatter: dateFormatter,
                            timeFormatter: timeFormatter,
                          ),
                        ],
                        if (_checkInTime == null)
                          const Text(
                            "Not checked in yet.",
                            style: TextStyle(color: Colors.grey),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),

              // Right Side: Action Buttons
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _isCheckedIn || _isCheckedOut
                            ? null // Disabled if already checked in
                            : () =>
                                  _handleCheckIn(attendanceProvider, user?.id),
                        icon: const Icon(Icons.login),
                        label: const Text('Check In'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        // Enabled ONLY if checked in AND not checked out
                        onPressed: (_isCheckedIn && !_isCheckedOut)
                            ? () =>
                                  _handleCheckOut(attendanceProvider, user?.id)
                            : null,
                        icon: const Icon(Icons.logout),
                        label: const Text('Check Out'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),
          const Text(
            "Attendance History",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // History Table
          Expanded(
            child: Card(
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Date')),
                      DataColumn(label: Text('Check In')),
                      DataColumn(label: Text('Check Out')),
                      DataColumn(label: Text('Status')),
                    ],
                    rows: attendanceProvider.attendanceRecords.map((record) {
                      return DataRow(
                        cells: [
                          DataCell(Text(record.date.toString().split(' ')[0])),
                          DataCell(
                            Text(
                              record.checkInTime
                                      ?.toString()
                                      .split(' ')[1]
                                      .substring(0, 5) ??
                                  '--:--',
                            ),
                          ),
                          DataCell(
                            Text(
                              record.checkOutTime
                                      ?.toString()
                                      .split(' ')[1]
                                      .substring(0, 5) ??
                                  '--:--',
                            ),
                          ),
                          DataCell(StatusBadge(status: record.status)),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow({
    required IconData icon,
    required Color color,
    required String label,
    required DateTime time,
    required DateFormat dateFormatter,
    required DateFormat timeFormatter,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
            Text(
              "${dateFormatter.format(time)} at ${timeFormatter.format(time)}",
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }

  void _handleCheckIn(AttendanceProvider provider, String? userId) {
    if (userId == null) return;

    setState(() {
      _checkInTime = DateTime.now();
      _isCheckedIn = true;
      _isCheckedOut = false;
    });

    // Also sync with backend for history
    provider.checkIn(userId);
  }

  void _handleCheckOut(AttendanceProvider provider, String? userId) {
    if (userId == null) return;

    setState(() {
      _checkOutTime = DateTime.now();
      _isCheckedOut = true;
    });

    // Also sync with backend for history
    provider.checkOut(userId);
  }
}
