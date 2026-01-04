import 'package:flutter/material.dart';

class NoteDetailsPage extends StatefulWidget {
  final String noteId;
  final String noteName;
  final String notedescription;

  const NoteDetailsPage({
    super.key,
    required this.noteId,
    required this.noteName,
    required this.notedescription,
  });

  @override
  State<NoteDetailsPage> createState() => _NoteDetailsPageState();
}

class _NoteDetailsPageState extends State<NoteDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.noteName,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Image.asset('assets/Images/Notes.png', width: 200),
            SizedBox(height: 20),
            Text(
              widget.noteName,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Text(widget.notedescription, style: TextStyle(fontSize: 20)),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Colors.greenAccent[700],
              ),
              onPressed: () {},
              child: Image.asset('assets/Images/Check.png', width: 30),
            ),
          ],
        ),
      ),
    );
  }
}
