import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_tournament_app/screens/admin/admin_panel.dart';
import 'package:flutter_tournament_app/screens/auth/login_screen.dart';
import 'package:flutter_tournament_app/screens/user/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FF Tournament App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            // Check for admin claim
            // This is a simple check; for production, use a more robust method
            if (snapshot.data!.email == 'admin@example.com') {
              return AdminPanel();
            }
            return HomeScreen();
          }
          return LoginScreen();
        },
      ),
    );
  }
}
