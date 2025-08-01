import 'package:flutter/material.dart';
import 'package:notes_app/database_helper.dart';
import 'package:notes_app/notes_model.dart';
import 'package:notes_app/screens/add_notes.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Note> notes = [];
  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    final data = await getNotes();
    setState(() {
      notes = data;
    });
  }

  void navigateToAddNote() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddNotePage()),
    );
    fetchNotes(); // refresh after returning
  }

  void delete(int id) async {
    await deleteNote(id);
    fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Notes',
          style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
              ),
              child: ListTile(
                tileColor: const Color.fromARGB(255, 241, 220, 245),
                title: Text(note.title),
                subtitle: Text(note.content),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => delete(note.id!),
                ),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddNotePage(note: note),
                    ),
                  );
                  fetchNotes();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: navigateToAddNote,
        child: Icon(Icons.add),
      ),
    );
  }
}
