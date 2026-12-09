import 'package:flutter/material.dart';
import 'package:quiz_app/ui/screens/questions/question_screen.dart';
import 'package:quiz_app/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentQuestionIndex = 0;
  int get totalQuestion => widget.quizService.quiz.questions.length;
  bool isQuizStarted = false;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      isQuizStarted = true;
      currentQuestionIndex = 0;
    });
  }

  void onAnswerSelected(String answer) {
    final question = widget.quizService.quiz.questions[currentQuestionIndex];
    widget.quizService.setPlayerAnswer(question.id, answer);
    setState(() {
      currentQuestionIndex++;
    });
  }

  void onReStartPressed() {
    widget.quizService.reset();
    setState(() {
      isQuizStarted = false;
      currentQuestionIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    if (!isQuizStarted) {
      activeScreen = WelcomeScreen(
        title: widget.quizService.quiz.title,
        onStartPresssed: onStartPressed,
      );
    } else if (currentQuestionIndex < totalQuestion) {
      activeScreen = QuestionScreen(
        question: widget.quizService.quiz.questions[currentQuestionIndex],
        onAnswerSelected: onAnswerSelected,
      );
    } else {
      activeScreen = ResultScreen(
        score: widget.quizService.score,
        total: totalQuestion,
        onReStartPressed: onReStartPressed,
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // TempoCorary welcome screen !! To be updated
          child: activeScreen,
        ),
      ),
    );
  }
}
