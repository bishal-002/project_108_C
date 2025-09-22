import 'package:flutter/material.dart';
import 'package:project/pages/home_page.dart';
import 'package:project/pages/welcome.dart';
import 'package:project/pages/signin_page.dart';
import 'package:project/pages/signup_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://iznvfmtxobvjpoecmxdj.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Iml6bnZmbXR4b2J2anBvZWNteGRqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTczMDM2MTEsImV4cCI6MjA3Mjg3OTYxMX0.OQAnXUZosqKbaZ7gGRqMgmpR_CwXhchB4PpsNNPI-b0",
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do List App',
      home: session == null ? WelcomePage() : HomePage(),
      routes: {
        '/welcome': (context) => WelcomePage(),
        '/signin': (context) => SignInPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => HomePage(),
      },
    );
  }
}
