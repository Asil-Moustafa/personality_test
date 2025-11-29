import 'package:flutter/material.dart';
import 'package:personality_test/data/question_data.dart';
import 'package:personality_test/models/personality.dart';
import 'package:personality_test/screens/question_screen.dart';
import 'package:personality_test/screens/result_screen.dart';
import 'package:personality_test/screens/start_screen.dart';

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  String activeScreen = 'startScreen';
  int index = 0;

  void increament(Personality answer) {
    setState(() {
      check[answer] = check[answer]! + 1;
      index++;
    });
    if (index == questionData.length) {
      setState(() {
        activeScreen = 'resultScreen';
      });
    }
  }

  void startTest() {
    setState(() {
      activeScreen = 'questionScreen';
    });
  }

  Map<Personality, int> check = {
    Personality.thinker: 0,
    Personality.feeler: 0,
    Personality.planner: 0,
    Personality.adventurer: 0,
  };
  Personality result() {
    Personality max = check.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
    return max;
  }

  void restart() {
    setState(() {
      index = 0;
      check.updateAll((key, value) => 0);
      activeScreen = 'startScreen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activeWidget = StartScreen(startTest);

    if (activeScreen == 'questionScreen') {
      activeWidget = QuestionScreen(increament, index);
    }
    if (activeScreen == 'resultScreen') {
      activeWidget = ResultScreen(max: result(), restart: restart);
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color.fromARGB(224, 53, 83, 119),
        body: Padding(
          padding: const EdgeInsets.all(25),
          child: Center(child: activeWidget),
        ),
      ),
    );
  }
}
