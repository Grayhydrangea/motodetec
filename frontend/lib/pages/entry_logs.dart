import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AttendancePage extends StatefulWidget {
 final String userId;
 AttendancePage({required this.userId});
 @override
 _AttendancePageState createState() => _AttendancePageState();
}
class _AttendancePageState extends State<AttendancePage> {
 List<dynamic> logs = [];
 bool isLoading = true;
 @override
 void initState() {
   super.initState();
   fetchLogs();
 }
 Future<void> fetchLogs() async {
   final url = Uri.parse('http://<YOUR_BACKEND_IP>:3000/api/users/logs/${widget.userId}');
   try {
     final response = await http.get(url);
     if (response.statusCode == 200) {
       setState(() {
         logs = json.decode(response.body);
         isLoading = false;
       });
     } else {
       print('Failed to load logs: ${response.statusCode}');
     }
   } catch (e) {
     print('Error: $e');
   }
 }
 String _formatDate(String timestamp) {
   final dt = DateTime.parse(timestamp);
   return '${dt.day}/${dt.month}/${dt.year}';
 }
 String _formatTime(String timestamp) {
   final dt = DateTime.parse(timestamp);
   return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} น.';
 }
 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("บันทึกการเข้า - ออก ของนิสิต"),
       backgroundColor: Colors.deepPurple,
     ),
     body: isLoading
         ? Center(child: CircularProgressIndicator())
         : logs.isEmpty
             ? Center(child: Text('ไม่พบข้อมูลการเข้า-ออก'))
             : ListView.builder(
                 padding: EdgeInsets.all(16),
                 itemCount: logs.length,
                 itemBuilder: (context, index) {
                   final log = logs[index];
                   return Card(
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(8),
                     ),
                     elevation: 5,
                     margin: EdgeInsets.only(bottom: 16),
                     child: Padding(
                       padding: EdgeInsets.all(16),
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Text('ชื่อ: ${log['name'] ?? '-'}'),
                           SizedBox(height: 8),
                           Text('เลขทะเบียน: ${log['license_plate'] ?? '-'}'),
                           SizedBox(height: 8),
                           Text('สถานที่: ${log['location'] ?? '-'}'),
                           SizedBox(height: 8),
                           Text('วันที่: ${_formatDate(log['time'])}'),
                           SizedBox(height: 8),
                           Text('เวลา: ${_formatTime(log['time'])}'),
                           SizedBox(height: 8),
                           Text('สถานะ: ${log['type'] ?? '-'}'),
                         ],
                       ),
                     ),
                   );
                 },
               ),
   );
 }
}