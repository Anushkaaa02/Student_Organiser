import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<String> notes = [];
  final controller = TextEditingController();

  void addNote() {
    if (controller.text.isEmpty) return;

    setState(() {
      notes.add(controller.text);
      controller.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Note Added")),
    );
  }

  void deleteNote(int index) {
    setState(() => notes.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: TextField(controller: controller),
        ),
        ElevatedButton(onPressed: addNote, child: Text("Add Note")),
        Expanded(
          child: ListView.builder(
            itemCount: notes.length,
            itemBuilder: (_, i) => Card(
              child: ListTile(
                title: Text(notes[i]),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => deleteNote(i),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}