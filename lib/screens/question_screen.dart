import 'package:flutter/material.dart';
import 'package:personality_test/data/question_data.dart';
import 'package:personality_test/models/personality.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen(this.increament, this.index, {super.key});
  final int index;
  final void Function(Personality chosenAnswer) increament;

  @override
  Widget build(BuildContext context) {
    final current = questionData[index];
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            current.text,
            style: TextStyle(fontSize: 20, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ...current.shuffledList.map((answer) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 40,
                ),
              ),
              onPressed: () {
                increament(answer.type);
              },
              child: Text(
                answer.text,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.deepPurple),
              ),
            );
          }),
        ],
      ),
    );
  }
}
