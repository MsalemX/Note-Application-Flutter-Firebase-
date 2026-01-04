// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously, file_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddNote extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  const AddNote({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Note')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Add Note', textAlign: TextAlign.center),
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
                          await Notes.add({
                            'id': FirebaseAuth.instance.currentUser!.uid,
                            'category_id': widget.categoryId,
                            'name': NoteNameController.text.trim(),
                            'description': NoteDescriptionController.text
                                .trim(),
                            'created_at': FieldValue.serverTimestamp(),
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
                            desc: 'Note added successfully.',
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
                    : Text('Add Note'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
