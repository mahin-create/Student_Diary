import 'package:flutter/material.dart';
import 'package:student_diary/model/dbservice.dart';
import 'package:student_diary/model/user.dart';

enum SortField { name, rollnumber }

class UserProvider with ChangeNotifier {
  final Dbservice _hiveService = Dbservice();
  final List<User> _users = [];

  List<User> get users => List.unmodifiable(_users);

  Future<void> loadUsers() async {
    await _hiveService.openBox();
    _users
      ..clear()
      ..addAll(await _hiveService.getUser());
    notifyListeners();
  }

  Future<void> addUser(User user) async {
    await _hiveService.addUser(user);
    _users.add(user);
    notifyListeners();
  }

  Future<void> updateUser(int index, User user) async {
    await _hiveService.updateUser(index, user);
    _users[index] = user;
    notifyListeners();
  }

  Future<void> deleteUser(int index) async {
    await _hiveService.deleteUser(index);
    _users.removeAt(index);
    notifyListeners();
  }

  void sort(SortField field, {bool ascending = true}) {
    int modifier = ascending ? 1 : -1;
    switch (field) {
      case SortField.name:
        _users.sort((a, b) => modifier * a.name.compareTo(b.name));
        break;
      case SortField.rollnumber:
        _users.sort((a, b) => modifier * a.rollnumber.compareTo(b.rollnumber));
        break;
    }
    notifyListeners(); // 🔔 UI will rebuild automatically
  }
}
