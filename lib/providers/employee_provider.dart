import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/data_service.dart';

class EmployeeProvider with ChangeNotifier {
  final DataService _dataService = DataService();

  List<UserModel> _employees = [];
  bool _isLoading = false;

  List<UserModel> get employees => _employees;
  bool get isLoading => _isLoading;

  Future<void> fetchEmployees() async {
    _isLoading = true;
    notifyListeners();
    try {
      _employees = await _dataService.getEmployees();
    } catch (e) {
      debugPrint(e.toString());
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addEmployee(UserModel user) async {
    await _dataService.addEmployee(user);
    _employees.add(user);
    notifyListeners();
  }

  Future<void> deleteEmployee(String id) async {
    await _dataService.deleteEmployee(id);
    _employees.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
