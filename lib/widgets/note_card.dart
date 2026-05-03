import 'package:flutter/material.dart';
import 'package:untitled3/db/sql_db.dart';
import 'package:untitled3/models/note_model.dart';

class NoteCard extends StatefulWidget {
  final Function() onDelete;
  final NoteModel note;
  const NoteCard({super.key, required this.note, required this.onDelete});

  @override
  State<NoteCard> createState() => _NoteCardState();
}

class _NoteCardState extends State<NoteCard> {
  bool _isChecked = false;
  void initState() {
    super.initState();
    _isChecked = widget.note.status == 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.blueGrey[200],
      ),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              SizedBox(
                width: 50,
                height: 50,
                child: Transform.scale(
                  scale: 2,
                  child: Checkbox(
                    value: _isChecked,
                    onChanged: (value) async {
                      int newStatus = value! ? 1 : 0;
                      await SqlHelper().updateOp(
                        values: {"status": newStatus},
                        id: [widget.note.id],
                      );
                      setState(() {
                        _isChecked = value;
                      });
                    },
                    activeColor: Colors.green,
                  ),
                ),
              ),
              const SizedBox(width: 10.0),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.note.title,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        decoration: _isChecked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    Text(
                      widget.note.desc,
                      style: TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        decoration: _isChecked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      widget.note.date,
                      style: TextStyle(
                        fontSize: 12.0,
                        decoration: _isChecked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: Colors.blueGrey.shade500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await SqlHelper().deleteOP(id: widget.note.id!);
                  widget.onDelete();
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
