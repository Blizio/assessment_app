import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  final String email;

  WelcomePage({required this.email});

  String get username => email.split('@')[0];

  @override
  Widget build(BuildContext context) {
    final String avatarUrl = 'https://avatar.iran.liara.run/public/boy';

    return Scaffold(
      appBar: AppBar(title: Text("Welcome")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circular profile image with error handling
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(avatarUrl),
              onBackgroundImageError: (error, stackTrace) {
                print('Avatar failed to load: $error');
              },
              backgroundColor: Colors.grey[200],
              child: ClipOval(
                child: Image.network(
                  avatarUrl,
                  fit: BoxFit.cover,
                  width: 120,
                  height: 120,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.person, size: 60, color: Colors.grey);
                  },
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Congratulations! Welcome, $username',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
