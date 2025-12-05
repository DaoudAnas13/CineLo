import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';

class DailyQuizScreen extends StatefulWidget {
  const DailyQuizScreen({super.key});

  @override
  State<DailyQuizScreen> createState() => _DailyQuizScreenState();
}

class _DailyQuizScreenState extends State<DailyQuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  bool finished = false;

  void answer(int index) {
    if (index == MockData.quizQuestions[currentQuestion]['answer']) {
      score += 10;
    }
    if (currentQuestion < MockData.quizQuestions.length - 1) {
      setState(() => currentQuestion++);
    } else {
      setState(() => finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Result')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Quiz Completed!', style: TextStyle(fontSize: 24)),
              Text('Score: $score pts', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.amber)),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Back"))
            ],
          ),
        ),
      );
    }

    final q = MockData.quizQuestions[currentQuestion];

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Quiz 🧠')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(value: (currentQuestion + 1) / MockData.quizQuestions.length),
            const SizedBox(height: 20),
            Text(q['question'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Spacer(),
            ...(q['options'] as List<String>).asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OutlinedButton(
                  onPressed: () => answer(entry.key),
                  style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                  child: Text(entry.value),
                ),
              );
            }),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}