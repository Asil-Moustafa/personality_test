import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startTest, {super.key});
  final void Function() startTest;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Discover Your Personality Type!',
            style: TextStyle(fontSize: 25, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text('💖 🗺️', style: TextStyle(fontSize: 35)),
          Text('📅 🧠', style: TextStyle(fontSize: 35)),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: startTest,
            child: Text(
              'Start Test',
              style: TextStyle(color: Colors.deepPurple),
            ),
          ),
        ],
      ),
    );
  }
}
