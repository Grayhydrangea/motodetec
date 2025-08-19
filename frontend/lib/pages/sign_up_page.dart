import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'home_page.dart';

class SignUpPage extends StatefulWidget {

  @override

  _SignUpPageState createState() => _SignUpPageState();

}

class _SignUpPageState extends State<SignUpPage> {

  final _auth = FirebaseAuth.instance;

  final _firestore = FirebaseFirestore.instance;

  String role = 'นิสิต';

  String email = '';

  String password = '';

  String phone = '';

  String licensePlate = '';

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(20.0),

          child: SingleChildScrollView(

            child: Column(

              children: [

                // ... UI เดิม ...

                DropdownButtonFormField<String>(

                  initialValue: role,

                  items: ['นิสิต', 'ผู้รักษาความปลอดภัย']

                      .map((label) => DropdownMenuItem(

                            value: label,

                            child: Text(label),

                          ))

                      .toList(),

                  onChanged: (val) => setState(() => role = val!),

                  decoration: InputDecoration(labelText: 'คุณคือ ?', border: OutlineInputBorder()),

                ),

                SizedBox(height: 10),

                TextField(

                  onChanged: (val) => email = val,

                  decoration: InputDecoration(labelText: 'อีเมล', border: OutlineInputBorder()),

                ),

                SizedBox(height: 10),

                TextField(

                  obscureText: true,

                  onChanged: (val) => password = val,

                  decoration: InputDecoration(labelText: 'รหัสผ่าน', border: OutlineInputBorder()),

                ),

                SizedBox(height: 10),

                TextField(

                  onChanged: (val) => phone = val,

                  decoration: InputDecoration(labelText: 'เบอร์โทรศัพท์', border: OutlineInputBorder()),

                ),

                SizedBox(height: 10),

                TextField(

                  onChanged: (val) => licensePlate = val,

                  decoration: InputDecoration(labelText: 'ทะเบียนรถ', border: OutlineInputBorder()),

                ),

                SizedBox(height: 20),

                ElevatedButton(

                  child: Text('Sign Up'),

                  onPressed: () async {

                    try {

                      final userCred = await _auth.createUserWithEmailAndPassword(

                        email: email,

                        password: password,

                      );

                      await _firestore.collection('users').doc(userCred.user!.uid).set({

                        'email': email,

                        'role': role,

                        'phone': phone,

                        'licensePlate': licensePlate,

                      });

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder: (_) => HomePage(username: email),

                        ),

                      );

                    } catch (e) {

                      print('Error: $e');

                    }

                  },

                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

}
 