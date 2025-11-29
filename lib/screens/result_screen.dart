import 'package:flutter/material.dart';
import 'package:personality_test/models/personality.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen({super.key, required this.max, required this.restart});
  final Personality max;
  final void Function() restart;
  final Map<Personality, String> result = {
    Personality.feeler:
        'You are a Feeler \n 💖 \n Empathetic, warm, and guided by emotion.',
    Personality.thinker:
        'You are a Thinker \n 🧠 \n Logical, curious, and focused on ideas.',
    Personality.planner:
        'You are a Planner \n 📅 \n Organized, strategic, and goal-oriented.',
    Personality.adventurer:
        'You are an Adventurer \n 🗺️ \n Spontaneous, bold, and always exploring.',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '${result[max]}',
          style: TextStyle(fontSize: 20, color: Colors.white),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 30),
        ElevatedButton(
          onPressed: restart,
          child: Text(
            'Restart Test',
            style: TextStyle(color: Colors.deepPurple),
          ),
        ),
      ],
    );
  }
}
