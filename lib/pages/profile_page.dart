import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(title: const Text('Profile'), backgroundColor: Colors.black),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.black,
              child: Icon(Icons.visibility,
                  color: Color(0xFFFF1E3A), size: 50),
            ),
            const SizedBox(height: 16),
            const Text('user_highspy',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('OWNER • HIGH SPY',
                style: TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 24),
            const Text('Versi 1.0.0',
                style: TextStyle(color: Colors.white38)),
          ],
        ),
      ),
    );
  }
}
