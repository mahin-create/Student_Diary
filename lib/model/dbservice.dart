import 'package:hive/hive.dart';
import 'package:student_diary/model/user.dart';

class Dbservice {
  Box<User>? _userbox;

  Future<void> openBox() async {
    _userbox = (await Hive.openBox<User>('user'));
  }

  Future<void> closeBox() async {
    await _userbox?.close();
    _userbox = null;
  }

  Future<void> addUser(User user) async {
    if (_userbox == null) {
      await openBox();
    }
    await _userbox!.add(user);
  }

  Future<List<User>> getUser() async {
    if (_userbox == null) {
      await openBox();
    }
    return _userbox!.values.toList();
  }

  Future<void> updateUser(int index, User user) async {
    if (_userbox == null) {
      await openBox();
    }
    await _userbox!.putAt(index, user);
  }

  Future<void> deleteUser(int index) async {
    if (_userbox == null) {
      await openBox();
    }
    await _userbox!.deleteAt(index);
  }
}
