// ignore_for_file: avoid_print

import 'package:firebase_project/Screens/Categories/edit.dart';
import 'package:firebase_project/Screens/Home/home_page.dart';
import 'package:firebase_project/Screens/Notes/AddNote.dart';
import 'package:firebase_project/Screens/Notes/EditNote.dart';
import 'package:firebase_project/Screens/Notes/notes_list_page.dart';
import 'package:firebase_project/Screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print(
          '======================================User is currently signed out!======================================',
        );
      } else {
        print(
          '======================================User is signed in!======================================',
        );
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirebaseAuth.instance.currentUser == null
          ? LoginScreen()
          : HomePage(),
      debugShowCheckedModeBanner: false,
      routes: {
        'home': (context) => const HomePage(),
        'addNote': (context) => const AddNote(categoryId: '', categoryName: ''),
        'editNote': (context) => const EditNote(
          categoryId: '',
          categoryName: '',
          noteName: '',
          noteDescription: '',
          noteId: '',
        ),
        'notesList': (context) =>
            const NotesListPage(categoryId: '', categoryName: ''),
        'editCategory': (context) =>
            const Edit(categoryName: '', categoryId: ''),
      },
    );
  }
}
