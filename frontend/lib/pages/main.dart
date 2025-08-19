import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'sign_in_page.dart';
import 'sign_up_page.dart';
import 'home_page.dart';

void main() async {
 WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
   options: DefaultFirebaseOptions.currentPlatform, // ถ้ามีไฟล์นี้
 );
 runApp(MotoEntryExitApp());
}
class MotoEntryExitApp extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
   return MaterialApp(
     title: 'Motorcycle Entry-Exit System',
     debugShowCheckedModeBanner: false,
     theme: ThemeData(
       primarySwatch: Colors.deepPurple,
       scaffoldBackgroundColor: Colors.white,
     ),
     initialRoute: '/login',
     routes: {
       '/login': (context) => SignInPage(),
       '/signup': (context) => SignUpPage(),
       '/home': (context) => HomePage(username: 'ผู้ใช้'),
     },
   );
 }
}