// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously, file_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

class EditNote extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  final String noteId;
  final String noteName;
  final String noteDescription;
  const EditNote({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.noteName,
    required this.noteDescription,
    required this.noteId,
  });

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  bool isLoading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController NoteNameController = TextEditingController();
  final TextEditingController NoteDescriptionController =
      TextEditingController();
  CollectionReference Notes = FirebaseFirestore.instance.collection('Notes');

  @override
  void dispose() {
    NoteNameController.dispose();
    NoteDescriptionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    NoteNameController.text = widget.noteName;
    NoteDescriptionController.text = widget.noteDescription;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Note')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Update Note', textAlign: TextAlign.center),
              SizedBox(height: 24),
              TextFormField(
                controller: NoteNameController,
                decoration: InputDecoration(
                  labelText: 'Note Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter category name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                maxLines: 5,
                controller: NoteDescriptionController,
                decoration: InputDecoration(
                  labelText: 'Note description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Note description';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        if (!_formKey.currentState!.validate()) return;

                        setState(() {
                          isLoading = true;
                        });

                        try {
                          await Notes.doc(widget.noteId).update({
                            'name': NoteNameController.text.trim(),
                            'description': NoteDescriptionController.text
                                .trim(),
                          });

                          setState(() {
                            isLoading = false;
                          });

                          NoteNameController.clear();
                          NoteDescriptionController.clear();

                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.success,
                            animType: AnimType.scale,
                            title: 'Success',
                            desc: 'Note updated successfully.',
                            btnOkOnPress: () {
                              Navigator.of(context).pop(true);
                            },
                          ).show();
                        } catch (error) {
                          setState(() {
                            isLoading = false;
                          });

                          AwesomeDialog(
                            context: context,
                            dialogType: DialogType.error,
                            animType: AnimType.rightSlide,
                            title: 'Error',
                            desc: 'Failed to add note: $error',
                            btnOkOnPress: () {},
                          ).show();
                        }
                      },
                child: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text('Edit Note'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
