import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  final String username;

  HomePage({required this.username});

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Color(0xFF6A4C9C), // สีม่วงจากรูป

        title: Row(

          children: [

            Icon(Icons.school),

            SizedBox(width: 10),

            Text('University of Phayao'),

          ],

        ),

        actions: [

          IconButton(

            icon: Icon(Icons.settings),

            onPressed: () {},

          ),

          IconButton(

            icon: Icon(Icons.notifications),

            onPressed: () {},

          ),

        ],

      ),

      body: Padding(

        padding: const EdgeInsets.all(20.0),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text('Hi, $username !', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),

            SizedBox(height: 20),

            Card(

              color: Color(0xFF6A4C9C), // สีม่วง

              child: ListTile(

                leading: Icon(Icons.account_circle, color: Colors.white),

                title: Text('ดูหน้าบัญชีของคุณกันเถอะ!', style: TextStyle(color: Colors.white)),

                onTap: () {

                  // ลิงก์ไปยังหน้าบัญชีผู้ใช้ (สามารถปรับตามที่ต้องการ)

                },

              ),

            ),

            SizedBox(height: 10),

            Card(

              color: Color(0xFF6A4C9C), // สีม่วง

              child: ListTile(

                leading: Icon(Icons.insert_chart, color: Colors.white),

                title: Text('ดูบันทึกการเข้า - ออก ของนิสิต', style: TextStyle(color: Colors.white)),

                onTap: () {

                  // ลิงก์ไปยังหน้าบันทึกการเข้า-ออก

                },

              ),

            ),

            SizedBox(height: 10),

            Card(

              color: Color(0xFF6A4C9C), // สีม่วง

              child: ListTile(

                leading: Icon(Icons.list_alt, color: Colors.white),

                title: Text('ดูรายงานการเข้า - ออก', style: TextStyle(color: Colors.white)),

                onTap: () {

                  // ลิงก์ไปยังหน้ารายงานการเข้า-ออก

                },

              ),

            ),

          ],

        ),

      ),

    );

  }

}
 