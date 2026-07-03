import 'package:flutter/material.dart';
import 'package:student_diary/homepage.dart';
import 'package:student_diary/model/provider.dart';
import 'package:student_diary/model/user.dart';
import 'package:provider/provider.dart';

class Useraddscreen extends StatefulWidget {
  const Useraddscreen({super.key});

  @override
  State<Useraddscreen> createState() => _UseraddscreenState();
}

class _UseraddscreenState extends State<Useraddscreen> {
  bool isvalidate = false;
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController rollnumbercontroller = TextEditingController();
  final TextEditingController registernumbercontroller =
      TextEditingController();
  final TextEditingController departmentcontroller = TextEditingController();
  final TextEditingController mobilecontroller = TextEditingController();
  final TextEditingController parentscontroller = TextEditingController();
  final TextEditingController parentsmobilecontroller = TextEditingController();
  Widget textfield(String text, TextEditingController controller, String word) {
    return Card(
      shadowColor: Colors.black,
      elevation: 12,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: text,
            errorText: isvalidate && controller.text.isEmpty ? word : null,
            enabledBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Student'),
        centerTitle: true,
        backgroundColor: Colors.lime,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              textfield('Name', namecontroller, 'Name cannot be Empty'),
              SizedBox(height: 20),
              textfield(
                'Roll Number',
                rollnumbercontroller,
                'Roll Number cannot be Empty',
              ),
              SizedBox(height: 20),
              textfield(
                'Register Number',
                registernumbercontroller,
                'Register Number cannot be Empty',
              ),
              SizedBox(height: 20),
              textfield(
                'Department',
                departmentcontroller,
                'Department cannot be Empty',
              ),
              SizedBox(height: 20),
              textfield(
                'Mobile Number',
                mobilecontroller,
                'Mobile Number cannot be Empty',
              ),
              SizedBox(height: 20),
              textfield(
                'Parents Name',
                parentscontroller,
                'Parents Name cannot be Empty',
              ),
              SizedBox(height: 20),
              textfield(
                'Parents Mobile Number',
                parentsmobilecontroller,
                'Parents Mobile Number cannot be Empty',
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isvalidate =
                        namecontroller.text.isEmpty ||
                        rollnumbercontroller.text.isEmpty ||
                        registernumbercontroller.text.isEmpty ||
                        departmentcontroller.text.isEmpty ||
                        mobilecontroller.text.isEmpty ||
                        parentscontroller.text.isEmpty ||
                        parentsmobilecontroller.text.isEmpty;
                  });
                  if (!isvalidate) {
                    final newuser = User(
                      name: namecontroller.text,
                      rollnumber: rollnumbercontroller.text,
                      registernumber: registernumbercontroller.text,
                      department: departmentcontroller.text,
                      mobilenumber: mobilecontroller.text,
                      parentsname: parentscontroller.text,
                      parentsnumber: parentsmobilecontroller.text,
                    );
                    context.read<UserProvider>().addUser(newuser);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lime,
                  foregroundColor: Colors.black,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Add Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
