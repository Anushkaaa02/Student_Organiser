import 'package:flutter/material.dart';
import 'task_screen.dart';
import 'schedule_screen.dart';
import 'notes_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  final screens = [
    TaskScreen(),
    ScheduleScreen(),
    NotesScreen(),
  ];

  final titles = ["Tasks", "Schedule", "Notes"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[index]),
        centerTitle: true,
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo.shade200, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 400),
          child: screens[index],
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.task,
                  color: index == 0 ? Colors.indigo : Colors.grey),
              onPressed: () => setState(() => index = 0),
            ),
            IconButton(
              icon: Icon(Icons.schedule,
                  color: index == 1 ? Colors.indigo : Colors.grey),
              onPressed: () => setState(() => index = 1),
            ),
            IconButton(
              icon: Icon(Icons.note,
                  color: index == 2 ? Colors.indigo : Colors.grey),
              onPressed: () => setState(() => index = 2),
            ),
          ],
        ),
      ),
    );
  }
}