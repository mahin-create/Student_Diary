import 'package:flutter/material.dart';
import 'package:student_diary/homepage.dart';
import 'package:student_diary/model/provider.dart';
import 'package:student_diary/model/user.dart';
import 'package:provider/provider.dart';

class Edituser extends StatefulWidget {
  final User user;
  final int index;
  const Edituser({super.key, required this.user, required this.index});

  @override
  State<Edituser> createState() => _EdituserState();
}

class _EdituserState extends State<Edituser> {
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
  void initState() {
    namecontroller.text = widget.user.name;
    rollnumbercontroller.text = widget.user.rollnumber;
    registernumbercontroller.text = widget.user.registernumber ?? '';
    departmentcontroller.text = widget.user.department ?? '';
    mobilecontroller.text = widget.user.mobilenumber ?? '';
    parentscontroller.text = widget.user.parentsname ?? '';
    parentsmobilecontroller.text = widget.user.parentsnumber ?? '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Student'),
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
                    final _user = User(
                      name: namecontroller.text,
                      rollnumber: rollnumbercontroller.text,
                      registernumber: registernumbercontroller.text,
                      department: departmentcontroller.text,
                      mobilenumber: mobilecontroller.text,
                      parentsname: parentscontroller.text,
                      parentsnumber: parentsmobilecontroller.text,
                    );
                    context.read<UserProvider>().updateUser(
                      widget.index,
                      _user,
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Updated Successfully'),
                        duration: const Duration(seconds: 1),
                      ),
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
                child: Text('Update Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
