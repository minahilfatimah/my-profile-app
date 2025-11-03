// lib/screens/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/my_profile.dart';
import 'about_me_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final profile = UserProfile.myProfile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // 1. Profile Picture (Circular)
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/profile.png'), // ⬅️ Check this path
                backgroundColor: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // 2. Name, Profession, Bio
            Text(
              profile.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              profile.profession,
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                profile.bio,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Divider(),
            const SizedBox(height: 10),

            // 3. Contact Details (Card Layout)
            _buildContactCard(profile),
            const SizedBox(height: 20),

            // 4. Social Media Icons (Row of IconButtons)
            _buildSocialMediaRow(context),
          ],
        ),
      ),
      // 5. Floating Action Button (FAB)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigation: Go to AboutMeScreen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AboutMeScreen()),
          );
        },
        backgroundColor: Colors.teal,
        child: const Icon(Icons.info_outline, color: Colors.white),
      ),
    );
  }

  Widget _buildContactCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _contactTile(Icons.email, "Email", profile.email),
            const Divider(),
            _contactTile(Icons.phone, "Phone", profile.phone),
            const Divider(),
            _contactTile(Icons.location_on, "Location", profile.location),
          ],
        ),
      ),
    );
  }

  // Helper widget for reusability
  Widget _contactTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      dense: true,
    );
  }

  Widget _buildSocialMediaRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        _socialIconButton(context, FontAwesomeIcons.linkedin, "LinkedIn"),
        _socialIconButton(context, FontAwesomeIcons.github, "GitHub"),
        _socialIconButton(context, FontAwesomeIcons.twitter, "Twitter"),
      ],
    );
  }

  // Helper widget for reusability
  Widget _socialIconButton(BuildContext context, IconData icon, String platform) {
    return IconButton(
      icon: FaIcon(icon, size: 30, color: Colors.teal),
      onPressed: () {
        // Placeholder action
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening $platform Link...')),
        );
      },
    );
  }
}