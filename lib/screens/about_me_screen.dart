// lib/screens/about_me_screen.dart

import 'package:flutter/material.dart';
import '../models/my_profile.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  final profile = UserProfile.myProfile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        backgroundColor: Colors.teal,
        // AppBar automatically creates a 'Back' button if navigated using push
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          // 1. Education Section
          _buildSectionTitle('🎓 Education'),
          _buildEducationItem(
            'Public Schools & Colleges Jutial Gilgit',
            'Completed Graduation (2023)',
          ),
          _buildEducationItem(
            'Karakoram International University',
            'BS Computer Sciences (3rd Year)',
          ),
          const Divider(height: 30),

          // 2. Skills Section (Using Wrap and Chip)
          _buildSectionTitle('💡 Skills'),
          Wrap(
            spacing: 8.0, // horizontal space
            runSpacing: 8.0, // vertical space
            children: profile.skills.map((skill) => Chip(
              label: Text(skill),
              backgroundColor: Colors.teal.shade50,
              labelStyle: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w600),
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            )).toList(),
          ),
          const Divider(height: 30),

          // 3. Hobbies Section
          _buildSectionTitle('🎨 Hobbies'),
          const ListTile(
            leading: Icon(Icons.fitness_center),
            title: Text('Reading Tech Blogs and Books'),
          ),
          const ListTile(
            leading: Icon(Icons.music_note),
            title: Text('Playing an Instrument/Listening to Music'),
          ),
          const ListTile(
            leading: Icon(Icons.brush),
            title: Text('Digital Art or Photography'),
          ),
        ],
      ),
    );
  }

  // Helper widget for Section Titles
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
      ),
    );
  }

  // Helper widget for Education Items
  Widget _buildEducationItem(String title, String subtitle) {
    return ListTile(
      leading: const Icon(Icons.school, color: Colors.grey),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
    );
  }
}