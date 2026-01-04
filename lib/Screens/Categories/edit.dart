// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

class Edit extends StatefulWidget {
  final String categoryName;
  final String categoryId;
  const Edit({super.key, required this.categoryName, required this.categoryId});

  @override
  State<Edit> createState() => _EditState();
}

class _EditState extends State<Edit> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();
  CollectionReference categories = FirebaseFirestore.instance.collection(
    'categories',
  );

  @override
  void dispose() {
    categoryNameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    categoryNameController.text = widget.categoryName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Category')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Edit Category', textAlign: TextAlign.center),
              SizedBox(height: 24),
              TextFormField(
                controller: categoryNameController,
                decoration: InputDecoration(
                  labelText: 'Category Name',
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
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  try {
                    await categories.doc(widget.categoryId).update({
                      'full_name': categoryNameController.text.trim(),
                    });
                    categoryNameController.clear();
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.success,
                      animType: AnimType.scale,
                      title: 'Success',
                      desc: 'Category updated successfully.',
                      btnOkOnPress: () {
                        Navigator.of(
                          context,
                        ).pushNamedAndRemoveUntil('home', (route) => false);
                      },
                    ).show();
                  } catch (error) {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.error,
                      animType: AnimType.rightSlide,
                      title: 'Error',
                      desc: 'Failed to update category: $error',
                      btnOkOnPress: () {},
                    ).show();
                  }
                },
                child: Text('Update Category'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
