import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:http/http.dart' as http;

import 'dart:convert';

import 'home_page.dart';

import 'sign_up_page.dart';

class SignInPage extends StatefulWidget {

  @override

  _SignInPageState createState() => _SignInPageState();

}

class _SignInPageState extends State<SignInPage> {

  String email = '';

  String password = '';

  final _auth = FirebaseAuth.instance;

  final _firestore = FirebaseFirestore.instance;

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(20.0),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              TextField(

                decoration: InputDecoration(

                  labelText: 'อีเมล',

                  border: OutlineInputBorder(),

                ),

                onChanged: (val) => email = val,

              ),

              SizedBox(height: 10),

              TextField(

                obscureText: true,

                decoration: InputDecoration(

                  labelText: 'รหัสผ่าน',

                  border: OutlineInputBorder(),

                ),

                onChanged: (val) => password = val,

              ),

              SizedBox(height: 20),

              ElevatedButton(

                child: Text('Sign In'),

                onPressed: () async {

                  try {

                    // 🔹 ล็อกอินกับ Firebase

                    final userCred = await _auth.signInWithEmailAndPassword(

                      email: email,

                      password: password,

                    );

                    // 🔹 บันทึก log ลง Firestore

                    await _firestore.collection('logins').add({

                      'uid': userCred.user?.uid,

                      'email': email,

                      'time': DateTime.now(),

                    });

                    // 🔹 ดึง idToken

                    final idToken = await userCred.user?.getIdToken();

                    // 🔹 เรียก backend ส่ง token ไปตรวจสอบ

                    final url = Uri.parse('http://10.0.2.2:3000/api/auth/verify'); 

                    final response = await http.post(

                      url,

                      headers: {

                        'Content-Type': 'application/json',

                        'Authorization': 'Bearer $idToken',

                      },

                    );

                    if (response.statusCode == 200) {

                      final data = jsonDecode(response.body);

                      String name = data['user']['name'] ?? 'ผู้ใช้';

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(builder: (_) => HomePage(username: name)),

                      );

                    } else {

                      print('❌ Token verification failed: ${response.body}');

                      ScaffoldMessenger.of(context).showSnackBar(

                        SnackBar(content: Text('เข้าสู่ระบบไม่สำเร็จ')),

                      );

                    }

                  } catch (e) {

                    print('❌ Login error: $e');

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(content: Text('อีเมลหรือรหัสผ่านไม่ถูกต้อง')),

                    );

                  }

                },

              ),

              TextButton(

                child: Text('Sign Up'),

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(builder: (_) => SignUpPage()),

                  );

                },

              ),

            ],

          ),

        ),

      ),

    );

  }

}
 