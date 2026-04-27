import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'widgets/firebase_options.dart';
import 'screens/note_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF11111B),
        colorSchemeSeed: const Color(0xFFCBA6F7),
        useMaterial3: true,
      ),
      home: const NoteListScreen(),
    );
  }
}
