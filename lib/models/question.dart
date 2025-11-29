import 'package:personality_test/models/answer.dart';

class Question {
  const Question(this.text, this.answer);
  final String text;
  final List<Answer> answer;
  List<Answer> get shuffledList {
    final shuffledList = List.of(answer);
    shuffledList.shuffle();
    return shuffledList;
  }
}
