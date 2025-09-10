
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
        SizedBox(height: 16),
        ListTile(
          leading: Icon(Icons.palette),
          title: Text('Theme'),
          subtitle: Text('Dark'),
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('App settings'),
        ),
        ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('About'),
          subtitle: Text('qb reader starter'),
        ),
      ],
    );
  }
}
