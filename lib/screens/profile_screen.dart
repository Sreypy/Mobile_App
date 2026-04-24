import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isTablet
            ? Row(
                children: [
                  Expanded(child: _profileCard()),
                  const SizedBox(width: 16),
                  Expanded(child: _infoCard()),
                ],
              )
            : Column(
                children: [
                  _profileCard(),
                  const SizedBox(height: 16),
                  _infoCard(),
                ],
              ),
      ),
    );
  }

  Widget _profileCard() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 40),
            SizedBox(height: 10),
            Text("User Name"),
          ],
        ),
      ),
    );
  }

  Widget _infoCard() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text("User information here"),
      ),
    );
  }
}
