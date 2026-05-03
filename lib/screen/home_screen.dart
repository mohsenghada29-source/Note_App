import 'package:flutter/material.dart';
import 'package:untitled3/db/sql_db.dart';
import 'package:untitled3/models/note_model.dart';
import 'package:untitled3/screen/add_new_note.dart';
import 'package:untitled3/widgets/note_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<NoteModel> allNotes = [];
  @override
  void initState() {
    super.initState();
    refreshScreen();
  }

  loadData() async {
    var data = await SqlHelper().readOp();
    allNotes.clear();
    allNotes = data.map((e) => NoteModel.fromMap(e)).toList();
  }

  refreshScreen() async {
    await loadData();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 20,
            right: 20,
            left: 20,
            bottom: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "All ToDos",
                style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search....",
                ),
              ),
              const SizedBox(height: 20.0),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return NoteCard(note: allNotes[index],onDelete: () => refreshScreen(),);
                  },
                  itemCount: allNotes.length,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNewNote()),
          ).then((value) => refreshScreen());
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
