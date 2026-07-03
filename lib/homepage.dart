import 'package:flutter/material.dart';
import 'package:student_diary/displayscreen.dart';
import 'package:student_diary/edituser.dart';
import 'package:student_diary/model/provider.dart';
import 'package:student_diary/useraddscreen.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final userprovider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Diary'),
        centerTitle: true,
        backgroundColor: Colors.lime,
        automaticallyImplyLeading: false,
        actions: [
          PopupMenuButton<SortField>(
            icon: Icon(Icons.sort),
            onSelected: (field) {
              context.read<UserProvider>().sort(field);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: SortField.name,
                child: Text('Sort using Name'),
              ),
              PopupMenuItem(
                value: SortField.rollnumber,
                child: Text('Sort using Roll Number'),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: userprovider.users.isEmpty
            ? const Center(child: Text('No Students added yet'))
            : ListView.builder(
                itemCount: userprovider.users.length,
                itemBuilder: (context, index) {
                  final user = userprovider.users[index];
                  return Card(
                    shadowColor: Colors.black,
                    elevation: 12,
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DisplayScreen(index: index),
                          ),
                        );
                      },
                      title: Text(user.name.toString()),
                      subtitle: Text(user.rollnumber.toString()),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Edituser(
                                    user: userprovider.users[index],
                                    index: index,
                                  ),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              size: 30,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              context.read<UserProvider>().deleteUser(index);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${user.name} removed'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lime,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Useraddscreen()),
          );
        },
        child: const Icon(Icons.add, size: 30, color: Colors.black),
      ),
    );
  }
}
