import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:my_app/screens/navbar_screen.dart';
import 'package:my_app/screens/onboarding_screen.dart';
import 'package:my_app/screens/welcom_screens.dart';
import 'package:my_app/screens/ProfileScreen.dart';
import 'package:my_app/screens/sign_in_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo App',
      home: SignInPage(),
    );
  }
}
