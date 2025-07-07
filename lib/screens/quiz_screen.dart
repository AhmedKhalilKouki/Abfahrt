import 'package:flutter/material.dart';
import 'dart:convert';
import 'dashboard_screen.dart';

// Frage-Klasse mit Bild
class Question {
  final String questionText;
  final List<String> answers;
  final int correctIndex;
  final String? imagePath;

  Question({
    required this.questionText,
    required this.answers,
    required this.correctIndex,
    this.imagePath,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      questionText: json['question'],
      answers: List<String>.from(json['answers']),
      correctIndex: json['correctIndex'],
      imagePath: json['image'],
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> questions = [];
  int currentQuestion = 0;
  bool answered = false;
  int? selectedAnswer;
  int score = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    final String jsonString = await DefaultAssetBundle.of(context)
        .loadString('assets/questions.json');
    final List<dynamic> jsonData = jsonDecode(jsonString);

    setState(() {
      questions = jsonData.map((q) => Question.fromJson(q)).toList();
      isLoading = false;
    });
  }

  void checkAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;
      if (index == questions[currentQuestion].correctIndex) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        answered = false;
        selectedAnswer = null;
      });
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Quiz beendet'),
          content: Text(
              'Du hast $score von ${questions.length} richtig beantwortet.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (context) => const DashboardScreen()),
                  (route) => false,
                );
              },
              child: const Text('OK'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theorie Quiz'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
              (route) => false,
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Frage ${currentQuestion + 1} von ${questions.length}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            if (question.imagePath != null)
              Center(
                child: Image.asset(
                  question.imagePath!,
                  height: 150,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              question.questionText,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            const SizedBox(height: 24),
            ...List.generate(question.answers.length, (index) {
              final isSelected = index == selectedAnswer;
              final isCorrect = index == question.correctIndex;

              Color? color;
              if (answered) {
                if (isCorrect) {
                  color = Colors.green;
                } else if (isSelected) {
                  color = Colors.red;
                }
              }

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        color ?? Theme.of(context).colorScheme.primary,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    question.answers[index],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            if (answered)
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  child: const Text('Nächste Frage'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
