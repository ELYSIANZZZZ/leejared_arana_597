import 'package:flutter/material.dart';
import 'package:modelhandler/screen/login_screen.dart';
import 'package:modelhandler/screen/product_screen.dart';
import 'package:modelhandler/screen/student_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://helemnjehsyigyuflnid.supabase.co', 
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhlbGVtbmplaHN5aWd5dWZsbmlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4ODI4NDYsImV4cCI6MjA4NzQ1ODg0Nn0.YXgBwgtiRfd9IVovrRzFZUjGVZNn1aQ5VKG-sb8qDAw');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}
