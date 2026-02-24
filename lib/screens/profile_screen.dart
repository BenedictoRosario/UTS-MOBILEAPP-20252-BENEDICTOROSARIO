import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Color.fromARGB(255, 93, 53, 118),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Username: Guest", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Email: guest@email.com",
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6A1B9A),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Logout"),
              ),
            )
          ],
        ),
      ),
    );
  }
}