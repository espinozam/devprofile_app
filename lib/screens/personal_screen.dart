import 'package:flutter/material.dart';

class PersonalScreen extends StatelessWidget {
  const PersonalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Espinoza - Edit Profile'),
      ),
      body: Center(
        child: const Text('Personal Screen'),
      )
    );
  }
}