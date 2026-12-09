import 'package:quiz_app/model/answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
      id: 'q1',
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
      id: 'q2',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String answer) {
    quiz.playerAnswers.removeWhere((a) => a.questionId == questionId);
    quiz.playerAnswers.add(Answer(questionId: questionId, title: answer));
  }

  int get score => quiz.questions
      .where(
        (q) => quiz.playerAnswers.any(
          (a) => a.questionId == q.id && a.title == q.goodAnswer,
        ),
      )
      .length;

  void reset() => quiz.playerAnswers.clear();
}
