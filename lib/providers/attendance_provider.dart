import 'package:flutter/material.dart';
import '../models/attendance_model.dart';
import '../services/data_service.dart';

class AttendanceProvider with ChangeNotifier {
  final DataService _dataService = DataService();

  List<AttendanceModel> _attendanceRecords = [];
  bool _isLoading = false;

  List<AttendanceModel> get attendanceRecords => _attendanceRecords;
  bool get isLoading => _isLoading;

  Future<void> fetchAttendance({String? employeeId}) async {
    _isLoading = true;
    notifyListeners();
    try {
      _attendanceRecords = await _dataService.getAttendance(
        employeeId: employeeId,
      );
    } catch (e) {
      debugPrint(e.toString());
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> checkIn(String employeeId) async {
    await _dataService.checkIn(employeeId);
    await fetchAttendance(employeeId: employeeId); // Refresh
  }

  Future<void> checkOut(String employeeId) async {
    await _dataService.checkOut(employeeId);
    await fetchAttendance(employeeId: employeeId); // Refresh
  }
}
