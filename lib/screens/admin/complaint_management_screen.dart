import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/complaint_provider.dart';
import '../../widgets/status_badge.dart';
import '../employee/complaints/complaint_detail_screen.dart';

class ComplaintManagementScreen extends StatefulWidget {
  const ComplaintManagementScreen({super.key});

  @override
  State<ComplaintManagementScreen> createState() =>
      _ComplaintManagementScreenState();
}

class _ComplaintManagementScreenState extends State<ComplaintManagementScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final complaintProvider = Provider.of<ComplaintProvider>(context);
    List complaints = complaintProvider.complaints;

    if (_filter == 'Pending') {
      complaints = complaintProvider.pendingComplaints;
    } else if (_filter == 'Resolved') {
      complaints = complaintProvider.resolvedComplaints;
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Complaint Management',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Row(
                  children: [
                    _buildFilterButton('All'),
                    const SizedBox(width: 8),
                    _buildFilterButton('Pending'),
                    const SizedBox(width: 8),
                    _buildFilterButton('Resolved'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Card(
                child: ListView.separated(
                  itemCount: complaints.length,
                  separatorBuilder: (c, i) => const Divider(),
                  itemBuilder: (context, index) {
                    final complaint = complaints[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text(complaint.category[0])),
                      title: Text(complaint.title),
                      subtitle: Text(
                        'Employee ID: ${complaint.employeeId} - ${complaint.createdAt.toString().split(' ')[0]}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          StatusBadge(status: complaint.status),
                          const SizedBox(width: 16),
                          Icon(Icons.chevron_right, color: Colors.grey[400]),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ComplaintDetailScreen(
                              complaintId: complaint.id,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String filter) {
    final isSelected = _filter == filter;
    return ElevatedButton(
      onPressed: () => setState(() => _filter = filter),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? Theme.of(context).primaryColor
            : Colors.grey[200],
        foregroundColor: isSelected ? Colors.white : Colors.black,
        elevation: 0,
      ),
      child: Text(filter),
    );
  }
}
