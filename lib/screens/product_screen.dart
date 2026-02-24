import 'package:flutter/material.dart';
import 'profile_screen.dart';

class ProductScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        backgroundColor: Color.fromARGB(255, 93, 53, 118),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(),
                ),
              );
            },
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          productItem(context, "Shoe", "Comfortable shoes", "\$49.99"),
          productItem(context, "T-Shirt", "Soft cotton", "\$19.99"),
          productItem(context, "Headphones", "Noise-canceling", "\$99.99"),
        ],
      ),
    );
  }

  Widget productItem(
      BuildContext context, String title, String subtitle, String price) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [
            Color(0xFFD4145A), // pink
            Color(0xFF6A1B9A), // ungu
          ],
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.shopping_bag, color: Color(0xFF6A1B9A)),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle,
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Column(
            children: [
              Text(price,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black87,
                      content: Text("Purchased $title"),
                    ),
                  );
                },
                child: Text("Buy"),
              )
            ],
          )
        ],
      ),
    );
  }
}