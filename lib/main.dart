import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:phone_diary/homepage.dart';
import 'package:phone_diary/model/dbservice.dart';
import 'package:phone_diary/model/provider.dart';
import 'package:phone_diary/model/user.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserAdapter());
  await Dbservice().openBox();
  await Hive.openBox<User>('user');
  runApp(
    ChangeNotifierProvider(
      create: (_) {
        final p = UserProvider();
        p.loadUsers();
        return p;
      },
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Homepage());
  }
}
