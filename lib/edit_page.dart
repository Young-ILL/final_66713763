import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EditPage extends StatefulWidget {
  final data;
  EditPage(this.data);

  @override
  _EditPageState createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late String name, detail, num;

  final url = "http://localhost/final_66713763/update_equipment.php";

  @override
  void initState() {
    super.initState();
    name = widget.data['eq_name'];
    detail = widget.data['detail'];
    num = widget.data['num'];
  }

  Future update() async {
    await http.post(Uri.parse(url), body: {
      "id": widget.data['id'],
      "eq_name": name,
      "detail": detail,
      "num": num
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("แก้ไข")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: TextEditingController(text: name),
              onChanged: (v) => name = v,
            ),
            TextField(
              controller: TextEditingController(text: num),
              onChanged: (v) => num = v,
            ),
            TextField(
              controller: TextEditingController(text: detail),
              onChanged: (v) => detail = v,
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: update, child: Text("บันทึก"))
          ],
        ),
      ),
    );
  }
}