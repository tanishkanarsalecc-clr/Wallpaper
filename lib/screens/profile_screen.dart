import 'package:flutter/material.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [

          SizedBox(height: 20),

          CircleAvatar(
            radius: 60,
            child: Icon(
              Icons.person,
              size: 60,
            ),
          ),

          SizedBox(height: 20),

          Center(
            child: Text(
              "Wallpaper Hub User",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 40),

          ListTile(
            leading: Icon(Icons.info),
            title: Text("About App"),
          ),

          ListTile(
            leading: Icon(Icons.star),
            title: Text("Rate App"),
          ),

          ListTile(
            leading: Icon(Icons.share),
            title: Text("Share App"),
          ),

          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
          ),
        ],
      ),
    );
  }
}