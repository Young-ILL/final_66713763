import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddPage extends StatefulWidget {
  @override
  _AddPageState createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  String name = "", detail = "", num = "", image = "";

  final url = "http://localhost/final_66713763/add_equipment.php";

  Future save() async {
    await http.post(Uri.parse(url), body: {
      "eq_name": name,
      "detail": detail,
      "num": num,
      "image": image
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("เพิ่มอุปกรณ์")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: "ชื่อ"),
              onChanged: (v) => name = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: "จำนวน"),
              onChanged: (v) => num = v,
            ),
            TextField(
              decoration: InputDecoration(labelText: "รายละเอียด"),
              onChanged: (v) => detail = v,
            ),
            TextField(
              decoration:
                  InputDecoration(labelText: "ชื่อรูป เช่น mouse.jpg"),
              onChanged: (v) => image = v,
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: save, child: Text("บันทึก"))
          ],
        ),
      ),
    );
  }
}