import 'package:flutter/material.dart';
import '../models/complaint_model.dart';
import '../services/data_service.dart';

class ComplaintProvider with ChangeNotifier {
  final DataService _dataService = DataService();

  List<ComplaintModel> _complaints = [];
  bool _isLoading = false;

  List<ComplaintModel> get complaints => _complaints;
  bool get isLoading => _isLoading;

  List<ComplaintModel> get pendingComplaints =>
      _complaints.where((c) => c.status == 'Pending').toList();
  List<ComplaintModel> get resolvedComplaints =>
      _complaints.where((c) => c.status == 'Resolved').toList();

  Future<void> fetchComplaints({String? employeeId}) async {
    _isLoading = true;
    notifyListeners();
    try {
      _complaints = await _dataService.getComplaints(employeeId: employeeId);
    } catch (e) {
      debugPrint(e.toString());
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addComplaint(ComplaintModel complaint) async {
    await _dataService.addComplaint(complaint);
    _complaints.add(complaint);
    notifyListeners();
  }

  Future<void> updateStatus(String id, String status) async {
    await _dataService.updateComplaintStatus(id, status);
    int index = _complaints.indexWhere((c) => c.id == id);
    if (index != -1) {
      _complaints[index] = _complaints[index].copyWith(
        status: status,
        dateResolved: status == 'Resolved' ? DateTime.now() : null,
      );
      notifyListeners();
    }
  }

  Future<void> replyToComplaint(String id, Message message) async {
    await _dataService.addMessageToComplaint(id, message);
    int index = _complaints.indexWhere((c) => c.id == id);
    if (index != -1) {
      List<Message> newMessages = List.from(_complaints[index].messages)
        ..add(message);
      _complaints[index] = _complaints[index].copyWith(messages: newMessages);
      notifyListeners();
    }
  }
}
