import 'package:blog_forum/screens/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://zjoprxdzbqrpjlcrjsuk.supabase.co',
    publishableKey: 'sb_publishable_7q21fRmG4wRapELmE18HFw_YvJaMNJZ',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
     home: AuthGate(),
    );
  }
}