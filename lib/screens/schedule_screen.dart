import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  final subjects = [
    {"name": "Math", "time": "10 AM"},
    {"name": "Physics", "time": "12 PM"},
    {"name": "CS", "time": "2 PM"},
    {"name": "English", "time": "4 PM"},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: subjects.length,
      itemBuilder: (_, i) {
        final s = subjects[i];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(s['name']!),
                content: Text("Time: ${s['time']}"),
              ),
            );
          },
          child: Card(
            color: Colors.indigo[100],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.book),
                  Text(s['name']!),
                  Text(s['time']!),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}