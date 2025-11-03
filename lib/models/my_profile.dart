// lib/models/my_profile.dart

class UserProfile {
  final String name;
  final String profession;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final List<String> skills;

  UserProfile({
    required this.name,
    required this.profession,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.skills,
  });

  // Example data
  static UserProfile myProfile = UserProfile(
    name: "Minahil Fatima",
    profession: "Student & Flutter Developer",
    bio: "Passionate about mobile development and creating elegant, user-friendly interfaces. Currently focused on mastering Flutter and Dart.",
    email: "minahil.fatima@example.com",
    phone: "+123 456 7890",
    location: "Gilgit, Pakistan",
    skills: const [
      'Flutter', 'Dart', 'Mobile UI/UX', 'REST APIs', 'Git', 'Problem Solving',
    ],
  );
}