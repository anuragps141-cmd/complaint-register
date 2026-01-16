import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/complaint_model.dart';
import '../../../providers/complaint_provider.dart';
import '../../../services/auth_service.dart';
import '../../../utils/constants.dart';
import '../../../widgets/status_badge.dart';

class ComplaintDetailScreen extends StatefulWidget {
  final String complaintId;

  const ComplaintDetailScreen({super.key, required this.complaintId});

  @override
  State<ComplaintDetailScreen> createState() => _ComplaintDetailScreenState();
}

class _ComplaintDetailScreenState extends State<ComplaintDetailScreen> {
  final _messageController = TextEditingController();

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final user = Provider.of<AuthService>(context, listen: false).currentUser;
    final message = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: user!.id,
      senderName: user.name,
      message: _messageController.text.trim(),
      timestamp: DateTime.now(),
    );

    await Provider.of<ComplaintProvider>(
      context,
      listen: false,
    ).replyToComplaint(widget.complaintId, message);
    _messageController.clear();
  }

  void _updateStatus(String? newStatus) {
    if (newStatus != null) {
      Provider.of<ComplaintProvider>(
        context,
        listen: false,
      ).updateStatus(widget.complaintId, newStatus);
    }
  }

  @override
  Widget build(BuildContext context) {
    final complaint = Provider.of<ComplaintProvider>(
      context,
    ).complaints.firstWhere((c) => c.id == widget.complaintId);
    final user = Provider.of<AuthService>(context).currentUser;
    final isAdmin = user?.role == AppConstants.roleAdmin;

    return Scaffold(
      appBar: AppBar(title: Text(complaint.title)),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    StatusBadge(status: complaint.status),
                                    Text(
                                      complaint.category,
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                                  ],
                                ),
                                if (isAdmin) ...[
                                  const SizedBox(height: 24),
                                  const Text('Update Status:'),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String>(
                                    // ignore: deprecated_member_use
                                    value: complaint.status,
                                    items:
                                        ['Pending', 'In Progress', 'Resolved']
                                            .map(
                                              (s) => DropdownMenuItem(
                                                value: s,
                                                child: Text(s),
                                              ),
                                            )
                                            .toList(),
                                    onChanged: _updateStatus,
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 24),
                                Text(
                                  'Description',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(complaint.description),
                                const SizedBox(height: 24),
                                if (complaint.imageUrl != null) ...[
                                  Text(
                                    'Attachment',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    height: 200,
                                    color: Colors.grey[200],
                                    child: const Center(
                                      child: Icon(
                                        Icons.image,
                                        size: 50,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                                const Spacer(),
                                const Divider(),
                                Text('Created: ${complaint.createdAt}'),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(24),
                    itemCount: complaint.messages.length,
                    itemBuilder: (context, index) {
                      final msg = complaint.messages[index];
                      final isMe = msg.senderId == user?.id;
                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isMe ? Colors.blue[100] : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg.senderName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              Text(msg.message),
                              Text(
                                msg.timestamp
                                    .toString()
                                    .split(' ')[1]
                                    .substring(0, 5),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: const InputDecoration(
                            hintText: 'Type a message...',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        onPressed: _sendMessage,
                        icon: const Icon(Icons.send),
                        color: Theme.of(context).primaryColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
