import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Professional Profile',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: ProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfilePage extends StatelessWidget {
  static const Color primaryColor = Color(0xFF2E3A59);
  static const Color backgroundColor = Color(0xFFF5F7FA);
  static const Color accentColor = Color(0xFF4A90E2);
  static const Color cardColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'Professional Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: primaryColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderSection(),
              SizedBox(height: 24.0),
              _buildAboutSection(),
              SizedBox(height: 24.0),
              _buildSkillsSection(),
              SizedBox(height: 24.0),
              _buildEducationSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: accentColor,
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
          ),
        ),
        SizedBox(height: 16.0),
        Text(
          'Kalum Fernando',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        SizedBox(height: 8.0),
        Text(
          'Senior Software Engineer',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: accentColor,
          ),
        ),
        SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on, color: Colors.grey[600], size: 18),
            SizedBox(width: 4.0),
            Text(
              'Colombo,Sri Lanka',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('About'),
        SizedBox(height: 12.0),
        Text(
          'Passionate software engineer with 5+ years of experience in developing scalable mobile and web applications. Expertise in Flutter, React, and cloud technologies with a strong focus on user experience and performance optimization.',
          style: TextStyle(fontSize: 16, height: 1.5, color: Colors.grey[700]),
        ),
        SizedBox(height: 16.0),
        Container(
          padding: EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            children: [
              Icon(Icons.work, color: accentColor, size: 20),
              SizedBox(width: 8.0),
              Text(
                'Currently at TechCorp Solutions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    final skills = [
      {'name': 'Flutter', 'level': 0.9},
      {'name': 'Dart', 'level': 0.9},
      {'name': 'Java', 'level': 0.8},
      {'name': 'JavaScript', 'level': 0.8},
      {'name': 'React', 'level': 0.7},
      {'name': 'Firebase', 'level': 0.8},
      {'name': 'Node.js', 'level': 0.7},
      {'name': 'MongoDB', 'level': 0.6},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Technical Skills'),
        SizedBox(height: 16.0),
        ...skills.map((skill) {
          return _buildSkillItem(skill['name'] as String, skill['level'] as double);
        }).toList(),
      ],
    );
  }

  Widget _buildSkillItem(String skillName, double proficiency) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skillName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: primaryColor,
                ),
              ),
              Text(
                '${(proficiency * 100).toInt()}%',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(height: 8.0),
          LinearProgressIndicator(
            value: proficiency,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(accentColor),
            minHeight: 6.0,
          ),
        ],
      ),
    );
  }

  Widget _buildEducationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Education'),
        SizedBox(height: 16.0),
        _buildEducationItem(
          title: 'Master of Science in Computer Science',
          institution: 'University of Moratuwa',
          year: 'Graduated: 2019',
        ),
        SizedBox(height: 16.0),
        _buildEducationItem(
          title: 'Google Flutter Certification',
          institution: 'Google Developers',
          year: 'Completed: 2023',
        ),
      ],
    );
  }

  Widget _buildEducationItem({
    required String title,
    required String institution,
    required String year,
  }) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          left: BorderSide(width: 4.0, color: accentColor),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: primaryColor,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            institution,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: accentColor,
            ),
          ),
          SizedBox(height: 8.0),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
              SizedBox(width: 4.0),
              Text(
                year,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: primaryColor,
      ),
    );
  }
}
