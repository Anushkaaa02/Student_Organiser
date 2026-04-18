import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'package:flutter/services.dart';

class TaskScreen extends StatefulWidget {
  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<Task> tasks = [];

  void addTask(Task task) {
    setState(() => tasks.add(task));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Task Added")),
    );
  }

  void toggleStatus(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
    HapticFeedback.lightImpact();
  }

  void deleteTask(int index) {
    setState(() => tasks.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Task Deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      body: tasks.isEmpty
          ? Center(child: Text("No Tasks Yet"))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final t = tasks[index];

                return AnimatedContainer(
                  duration: Duration(milliseconds: 400),
                  margin:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Card(
                    elevation: 6,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: t.isCompleted
                            ? Colors.green
                            : Colors.orange,
                        child: Icon(Icons.task, color: Colors.white),
                      ),
                      title: Text(
                        t.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          decoration: t.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle:
                          Text("${t.description}\n${t.date}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            t.isCompleted
                                ? Icons.check_circle
                                : Icons.pending,
                            color: t.isCompleted
                                ? Colors.green
                                : Colors.orange,
                          ),
                          IconButton(
                            icon:
                                Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteTask(index),
                          )
                        ],
                      ),
                      onTap: () => toggleStatus(index),
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () async {
            final newTask = await Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => AddTaskScreen()),
            );
            if (newTask != null) addTask(newTask);
          },
        ),
      
    );
  }
}