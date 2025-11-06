import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_notes/screens/home_page.dart';
import 'package:my_notes/screens/log_in_screens.dart';
import 'package:my_notes/screens/sign_up_screens.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My Notes",
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, asyncSnapshot) {
          if(asyncSnapshot.hasData){
            return const HomePage();
          }else {
            return LogInScreens();
          }
        }
      ),
    );
  }
}
