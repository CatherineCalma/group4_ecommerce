import 'package:flutter/material.dart';

class Group4 extends StatelessWidget {
  const Group4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: const Color.fromARGB(255, 233, 136, 196),
      ),
      body: const Center(
        child: Text(
          'Welcome to Bilipop!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
