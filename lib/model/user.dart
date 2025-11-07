import 'package:hive/hive.dart';
part 'user.g.dart';

@HiveType(typeId: 1) // Use a new unique ID
class User {
  @HiveField(0)
  String name;

  @HiveField(1)
  String rollnumber;

  @HiveField(2)
  String? registernumber;

  @HiveField(3)
  String? department;

  @HiveField(4)
  String? mobilenumber;

  @HiveField(5)
  String? parentsname;

  @HiveField(6)
  String? parentsnumber;

  User({
    required this.name,
    required this.rollnumber,
    required this.registernumber,
    required this.department,
    required this.mobilenumber,
    required this.parentsname,
    required this.parentsnumber,
  });
}
