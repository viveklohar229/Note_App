import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/providers/notes/notes_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes "),
        centerTitle: true,
      ),
      body: Consumer<NotesProvider>(
        builder: (context, provider, child) {
          return provider.notes.isEmpty? Center(child: Text("There is no any notes. Please click add icon to add a note")) : ListView(
            children: [
              for(NoteModel note in provider.notes)
                ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.desc),
                  leading: Icon(CupertinoIcons.book),
                  trailing: IconButton(
                      onPressed: (){
                         provider.deleteNote(note);
                      },
                      icon: Icon(Icons.delete)
                  ),
                )
            ],
          );
        }
      ),

      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.pushNamed(context, '/addNote');
          },
        child: Icon(Icons.add),
      ),
    );
  }
}
