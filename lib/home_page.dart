import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  List data = [];
  String keyword = "";

  final String url = "http://localhost/final_66713763";

  Future fetchData() async {
    var res = await http.get(Uri.parse("$url/get_equipment.php"));
    setState(() {
      data = json.decode(res.body);
    });
  }

  Future search() async {
    var res = await http.get(
        Uri.parse("$url/search_equipment.php?keyword=$keyword"));
    setState(() {
      data = json.decode(res.body);
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // ✅ Drawer (เหมือนโจทย์)
  Widget drawer() {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: Colors.deepPurple,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 30),
                ),
                SizedBox(height: 10),
                Text(
                  "66713763",
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  "warut petkamnerd",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("หน้าแรก"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            leading: Icon(Icons.login),
            title: Text("เข้าสู่ระบบ"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/login');
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart),
            title: Text("อุปกรณ์"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/equipment');
            },
          ),
        ],
      ),
    );
  }

  // ✅ สำคัญ: build() (ของคุณยังไม่มี)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: drawer(),
      appBar: AppBar(
        title: Text("หน้าแรก"),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "ค้นหาอุปกรณ์",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                keyword = value;
                search();
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (c, i) {
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      "$url/images/${data[i]['image']}",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(data[i]['eq_name']),
                    subtitle: Text(data[i]['detail']),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}