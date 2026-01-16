import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';
import '../../providers/employee_provider.dart';
import '../../widgets/status_badge.dart';

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  String? _selectedEmployeeId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AttendanceProvider>(context, listen: false).fetchAttendance();
      Provider.of<EmployeeProvider>(context, listen: false).fetchEmployees();
    });
  }

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    final employeeProvider = Provider.of<EmployeeProvider>(context);
    final employees = employeeProvider.employees;

    // Filter attendance records for the selected employee
    final selectedRecords = _selectedEmployeeId == null
        ? []
        : attendanceProvider.attendanceRecords
              .where((r) => r.employeeId == _selectedEmployeeId)
              .toList();

    // Sort records by date descending
    selectedRecords.sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Attendance Report',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    // LEFT SIDE: Employee List
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              color: Colors.grey.shade100,
                              child: const Text(
                                'Employees',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Expanded(
                              child: employees.isEmpty
                                  ? const Center(
                                      child: Text('No employees found'),
                                    )
                                  : ListView.separated(
                                      itemCount: employees.length,
                                      separatorBuilder: (ctx, i) =>
                                          const Divider(height: 1),
                                      itemBuilder: (context, index) {
                                        final emp = employees[index];
                                        final isSelected =
                                            emp.id == _selectedEmployeeId;
                                        return ListTile(
                                          selected: isSelected,
                                          selectedTileColor: Colors.blue
                                              .withValues(alpha: 0.1),
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                Colors.blue.shade100,
                                            child: Text(
                                              emp.name.isNotEmpty
                                                  ? emp.name[0].toUpperCase()
                                                  : '?',
                                              style: TextStyle(
                                                color: Colors.blue.shade800,
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            emp.name,
                                            style: TextStyle(
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                          subtitle: Text(emp.email),
                                          trailing: ElevatedButton(
                                            onPressed: () {
                                              setState(() {
                                                _selectedEmployeeId = emp.id;
                                              });
                                            },
                                            style: ElevatedButton.styleFrom(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                              backgroundColor: isSelected
                                                  ? Colors.blue.shade700
                                                  : null, // Highlight button if selected
                                              foregroundColor: isSelected
                                                  ? Colors.white
                                                  : null,
                                            ),
                                            child: const Text('View History'),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _selectedEmployeeId = emp.id;
                                            });
                                          },
                                        );
                                      },
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // RIGHT SIDE: Attendance Details
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            color: Colors.grey.shade50,
                            child: Text(
                              _selectedEmployeeId == null
                                  ? 'Attendance Details'
                                  : 'History for ${employees.firstWhere((e) => e.id == _selectedEmployeeId).name}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Expanded(
                            child: _selectedEmployeeId == null
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.touch_app_outlined,
                                          size: 64,
                                          color: Colors.grey.shade400,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'Select an employee to view details',
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : selectedRecords.isEmpty
                                ? const Center(
                                    child: Text('No attendance records found'),
                                  )
                                : SingleChildScrollView(
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: DataTable(
                                        headingRowColor:
                                            WidgetStateProperty.all(
                                              Colors.white,
                                            ),
                                        columns: const [
                                          DataColumn(label: Text('Date')),
                                          DataColumn(
                                            label: Text('Check In Time'),
                                          ),
                                          DataColumn(
                                            label: Text('Check Out Time'),
                                          ),
                                          DataColumn(label: Text('Status')),
                                        ],
                                        rows: selectedRecords.map((record) {
                                          return DataRow(
                                            cells: [
                                              DataCell(
                                                Text(
                                                  record.date.toString().split(
                                                    ' ',
                                                  )[0],
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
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
                                              DataCell(
                                                StatusBadge(
                                                  status: record.status,
                                                ),
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      ),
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
          ],
        ),
      ),
    );
  }
}
