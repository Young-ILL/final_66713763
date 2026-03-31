import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'add_page.dart';
import 'edit_page.dart';

class EquipmentPage extends StatefulWidget {
  @override
  _EquipmentPageState createState() => _EquipmentPageState();
}

class _EquipmentPageState extends State<EquipmentPage> {
  List data = [];
  final String url = "http://localhost/final_66713763";

  Future load() async {
    var res = await http.get(Uri.parse("$url/get_equipment.php"));
    setState(() {
      data = json.decode(res.body);
    });
  }

  Future delete(id) async {
    await http.post(Uri.parse("$url/delete_equipment.php"),
        body: {"id": id});
    load();
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  void confirmDelete(id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("ยืนยันการลบ"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("ยกเลิก")),
          TextButton(
              onPressed: () {
                delete(id);
                Navigator.pop(context);
              },
              child: Text("ลบ")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Equipment List"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddPage()),
          );
          load();
        },
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (c, i) {
          return Card(
            child: ListTile(
              leading: Image.network(
                  "$url/images/${data[i]['image']}"),
              title: Text(data[i]['eq_name']),
              subtitle: Text(data[i]['detail']),
              trailing: PopupMenuButton(
                itemBuilder: (c) => [
                  PopupMenuItem(
                    child: Text("แก้ไข"),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditPage(data[i]),
                        ),
                      );
                      load();
                    },
                  ),
                  PopupMenuItem(
                    child: Text("ลบ"),
                    onTap: () => confirmDelete(data[i]['id']),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}