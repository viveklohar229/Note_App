import 'package:flutter/material.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/providers/notes/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: Column(
            spacing: 20,
            children: [
              TextFormField(
                controller: title,
                decoration: InputDecoration(
                  hintText: "Title"
                ),
              ),
              TextFormField(
                controller: desc,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Description"
                ),
              ),
              ElevatedButton(
                  onPressed: (){
                    if(formKey.currentState!.validate()){
                      NoteModel note = NoteModel(title.text, desc.text);
                      Provider.of<NotesProvider>(context, listen: false).addNote(note);
                      Navigator.pop(context);
                    };
                  },
                  child: Text("Save")
              ),
            ],
          ),
        ),
      ),
    );
  }
}
