import 'package:flutter/material.dart';
import 'package:student_diary/homepage.dart';
import 'package:student_diary/model/provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class DisplayScreen extends StatefulWidget {
  int index = 0;
  DisplayScreen({super.key, required this.index});

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}

class _DisplayScreenState extends State<DisplayScreen> {
  Future<void> makephonecall(String phonenumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phonenumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $uri';
    }
  }

  @override
  Widget build(BuildContext context) {
    final userprovider = context.watch<UserProvider>();
    final user = userprovider.users[widget.index];
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Page'),
        centerTitle: true,
        backgroundColor: Colors.lime,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Name:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(user.name.toString(), style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              Text(
                'Roll Number:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(user.rollnumber.toString(), style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              Text(
                'Register Number:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                user.registernumber.toString(),
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 20),
              Text(
                'Department:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(user.department.toString(), style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              Text(
                'Mobile Number:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      user.mobilenumber.toString(),
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      makephonecall(user.mobilenumber.toString());
                    },
                    icon: Icon(Icons.phone, color: Colors.blue),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Parents Name:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(user.parentsname.toString(), style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              Text(
                'Parents Mobile Number:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      user.parentsnumber.toString(),
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      makephonecall(user.parentsnumber.toString());
                    },
                    icon: Icon(Icons.phone, color: Colors.blue),
                  ),
                ],
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Homepage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.lime,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(20),
                  ),
                ),
                child: Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
