import 'package:flutter/material.dart';
import 'package:untitled3/db/sql_db.dart';
import 'package:untitled3/models/note_model.dart';
import 'package:untitled3/widgets/text_form_field.dart';

class AddNewNote extends StatefulWidget {
  const AddNewNote({super.key});

  @override
  State<AddNewNote> createState() => _AddNewNoteState();
}

class _AddNewNoteState extends State<AddNewNote> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add new Note"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            MyTextFormField(
              hint: "Title",
              icon: const Icon(Icons.edit),
              controller: _titleController,
            ),
            MyTextFormField(
              hint: "Description",
              icon: Icon(Icons.edit),
              controller: _descriptionController,
            ),
            MyTextFormField(
              hint: "Date",
              icon: Icon(Icons.date_range),
              controller: _dateController,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: Colors.red,
              ),
              onPressed: () async{
                NoteModel newNote = NoteModel(
                  title: _titleController.text,
                  date: _dateController.text,
                  desc: _descriptionController.text,
                  status: 0,
                );
                 await SqlHelper().inserOP(data: newNote.toMap());
                Navigator.pop(context);
              //   Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(builder: (context) => const HomeScreen()),
              //   );
              },

              child: const Text(
                "+Add",
                style: TextStyle(
                  fontSize: 22.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
