import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('การตั้งค่า'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () {
                // ฟังก์ชันการแก้ไขบัญชีผู้ใช้
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16), backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.edit, color: Colors.white),
                  SizedBox(width: 16),
                  Text(
                    'แก้ไขบัญชีส่วนตัว',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // ฟังก์ชันการตั้งค่าการแจ้งเตือน
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16), backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.notifications, color: Colors.white),
                  SizedBox(width: 16),
                  Text(
                    'ตั้งค่าการแจ้งเตือน',
                    style: TextStyle(color: Colors.white),
                  ),
                  Spacer(),
                  DropdownButton<String>(
                    value: 'เปิด',
                    items: <String>['เปิด', 'ปิด']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      // ทำการเปลี่ยนแปลงสถานะที่เลือก
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}