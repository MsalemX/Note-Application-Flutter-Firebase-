import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/Screens/Notes/AddNote.dart';
import 'package:firebase_project/Screens/Notes/EditNote.dart';
import 'package:firebase_project/Screens/Notes/note_details_page.dart';
import 'package:flutter/material.dart';

class NotesListPage extends StatefulWidget {
  final String categoryId;
  final String categoryName;

  const NotesListPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<NotesListPage> createState() => _NotesListPageState();
}

class _NotesListPageState extends State<NotesListPage> {
  bool isLoading = true;

  List<QueryDocumentSnapshot> notes = [];

  void fetchData() async {
    QuerySnapshot documents = await FirebaseFirestore.instance
        .collection('Notes')
        .where('category_id', isEqualTo: widget.categoryId)
        .get();
    notes.clear();

    notes.addAll(documents.docs);

    setState(() {
      isLoading = false;
    });
  }

  void delete(String docId) async {
    await FirebaseFirestore.instance.collection('Notes').doc(docId).delete();
    notes.removeWhere((element) => element.id == docId);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.categoryName,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,

        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AddNote(
                categoryId: widget.categoryId,
                categoryName: widget.categoryName,
              ),
            ),
          );
          if (result == true) {
            fetchData();
          }
        },
        child: Icon(Icons.add),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : notes.isEmpty
          ? Center(
              child: Text(
                'There are no Notes added yet!',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () async {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => NoteDetailsPage(
                          noteId: notes[index].id,
                          noteName: notes[index]['name'],
                          notedescription: notes[index]['description'],
                        ),
                      ),
                    );
                  },
                  onLongPress: () {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.scale,
                      title: 'Choose option',
                      btnOkText: 'Edit',
                      btnOkOnPress: () async {
                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => EditNote(
                              noteId: notes[index].id,
                              categoryId: widget.categoryId,
                              categoryName: widget.categoryName,
                              noteDescription: notes[index]['description'],
                              noteName: notes[index]['name'],
                            ),
                          ),
                        );
                        if (result == true) {
                          fetchData();
                        }
                      },
                      btnCancelText: 'Delete',
                      btnCancelOnPress: () {
                        delete(notes[index].id);
                      },
                    ).show();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Image.asset('assets/Images/Notes.png', width: 75),

                        ListTile(
                          title: Center(
                            child: Text(
                              notes[index]['name'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                            ),
                          ),
                          subtitle: Center(
                            child: Text(
                              maxLines: 1,
                              notes[index]['description'],
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
