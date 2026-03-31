import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  String username = "";
  String password = "";

  final url = "http://localhost/final_66713763/login.php";

  Future login() async {
    var res = await http.post(Uri.parse(url), body: {
      "username": username,
      "password": password
    });

    var data = json.decode(res.body);

    if (data['status'] == "success") {
      Navigator.pushNamed(context, '/equipment');
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Login Fail")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login System")),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 320,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, size: 80),

                SizedBox(height: 20),

                TextField(
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => username = v,
                ),

                SizedBox(height: 10),

                TextField(
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  onChanged: (v) => password = v,
                ),

                SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    child: Text("LOGIN"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}