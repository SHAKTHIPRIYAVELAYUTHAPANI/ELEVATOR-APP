import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            SizedBox(height: 20),
            Text('Name: Demo User'),
            Text('Email: demo@example.com'),
            SizedBox(height: 30),
            TextField(decoration: InputDecoration(labelText: 'Update Name')),
            SizedBox(height: 10),
            ElevatedButton(onPressed: null, child: Text('Save Changes'))
          ],
        ),
      ),
    );
  }
}
