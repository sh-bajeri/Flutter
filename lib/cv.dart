import 'package:flutter/material.dart';

class CV extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CV',style: TextStyle(color: Colors.purple),),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.white,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('images/profile.jpg'),
                  ),
                  Divider(),
                  Text(
                    'Shima Bajeri',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.purple),
                  ),
                  Divider(),
                  Text(
                    'Scientific And Practical Skills ',
                    style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                  ),
                  Divider(),
                  _buildContactRow('Email', '09Shima.baj@gmail.com'),
                  Divider(),
                  _buildContactRow('Phone', '715484821'),
                  Divider(),
                  Text(
                    'Skills',
                    style: TextStyle(fontSize: 18,color: Colors.purple),
                  ),
                  Divider(),
                  _buildSkills(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(value),
      ],
    );
  }

  Widget _buildSkills() {
    final skills = [
      'Computer Skills',
      'Writing Report',
      'Website Design',
      'photography skills ',
      '',
    ];


    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: Column(
        children: skills.map((skill) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              children: [
                // Icon(Icons.check, color: Colors.green),
                SizedBox(width: 10),
                Text(skill),
              ],
            ),
          );
        }).toList(),
      ),
    );

  }
}