import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/providers.dart';

class DailyQuizScreen extends ConsumerStatefulWidget {
  const DailyQuizScreen({super.key});

  @override
  ConsumerState<DailyQuizScreen> createState() => _DailyQuizScreenState();
}

class _DailyQuizScreenState extends ConsumerState<DailyQuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  bool finished = false;

  void answer(List<Map<String, dynamic>> questions, int index) {
    if (index == questions[currentQuestion]['answer']) {
      score += 10;
    }
    if (currentQuestion < questions.length - 1) {
      setState(() => currentQuestion++);
    } else {
      setState(() => finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final quizzesAsync = ref.watch(quizzesProvider);

    return quizzesAsync.when(
      data: (questions) {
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

        if (questions.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Daily Quiz 🧠')),
            body: const Center(child: Text('No quizzes available')),
          );
        }

        final q = questions[currentQuestion];

        return Scaffold(
          appBar: AppBar(title: const Text('Daily Quiz 🧠')),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LinearProgressIndicator(value: (currentQuestion + 1) / questions.length),
                const SizedBox(height: 20),
                Text(q['question'] ?? 'Question?', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const Spacer(),
                ...(q['options'] as List<dynamic>? ?? []).asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: OutlinedButton(
                      onPressed: () => answer(questions, entry.key),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                      child: Text(entry.value.toString()),
                    ),
                  );
                }),
                const Spacer(),
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('Daily Quiz 🧠')),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, s) => Scaffold(
        appBar: AppBar(title: const Text('Daily Quiz 🧠')),
        body: Center(child: Text('Error: $e')),
      ),
    );
  }
}