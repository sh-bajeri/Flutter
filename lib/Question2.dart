import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Question2 extends StatefulWidget {
  @override
  State<Question2> createState() => _Question2State();
}

class _Question2State extends State<Question2> {
  TextEditingController saveController = TextEditingController();
  TextEditingController showController = TextEditingController();

  saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("myText", saveController.text);
  }

  getData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? text = prefs.getString("myText");
    showController.text = text ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SharedPreferences")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: saveController,
              decoration: InputDecoration(labelText: "اكتب نص للحفظ"),
            ),
            ElevatedButton(
              onPressed: saveData,
              child: Text("حفظ"),
            ),
            SizedBox(height: 30),
            TextField(
              controller: showController,
              decoration: InputDecoration(labelText: "عرض النص المحفوظ"),
            ),
            ElevatedButton(
              onPressed: getData,
              child: Text("عرض"),
            ),
          ],
        ),
      ),
    );
  }
}