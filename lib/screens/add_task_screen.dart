import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final title = TextEditingController();
  final desc = TextEditingController();
  String date = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Task")),

 

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: title, decoration: InputDecoration(labelText: "Title")),
            TextField(controller: desc, decoration: InputDecoration(labelText: "Description")),
            ElevatedButton(
              onPressed: () async {
                var picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (picked != null) {
                  setState(() {
                    date = picked.toString().split(" ")[0];
                  });
                }
              },
              child: Text("Pick Date"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  Task(title: title.text, description: desc.text, date: date),
                );
              },
              child: Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}