import 'package:quiz_app/model/answer.dart';

import 'question.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  final List<Answer> playerAnswers = [];

  Quiz({required this.title, required this.questions});
}
