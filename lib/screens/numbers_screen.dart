import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> {
  final FlutterTts tts = FlutterTts();

  final List<int> numbers = List.generate(101, (index) => index);

  int selectedNumber = 1;
  int firstNumber = 5;
  int secondNumber = 3;
  int answer = 0;
  int score = 0;
  String feedback = '';

  @override
  void initState() {
    super.initState();
    tts.setLanguage('en-US');
    tts.setSpeechRate(0.4);
    generateQuestion();
  }

  void generateQuestion() {
    final random = Random();
    firstNumber = random.nextInt(10) + 1;
    secondNumber = random.nextInt(10) + 1;

    if (random.nextBool()) {
      answer = firstNumber + secondNumber;
    } else {
      if (secondNumber > firstNumber) {
        final temp = firstNumber;
        firstNumber = secondNumber;
        secondNumber = temp;
      }
      answer = firstNumber - secondNumber;
    }

    feedback = '';
    setState(() {});
  }

  Future<void> speakNumber() async {
    await tts.stop();
    await tts.speak(selectedNumber.toString());
  }

  void checkAnswer(int value) {
    setState(() {
      if (value == answer) {
        score++;
        feedback = 'Excellent! Great work! ⭐';
      } else {
        feedback = 'Try again! You can do it! 💪';
      }
    });
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text(
          'Numbers & Math',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFFB4A2),
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),
          const Text(
            'Let’s Learn Numbers! 🔢',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49318F),
            ),
          ),
          const SizedBox(height: 5),
          const Text('Explore numbers from 0 to 100!'),
          const SizedBox(height: 12),

          // Selected Number
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE0D8),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                Text(
                  '$selectedNumber',
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF49318F),
                  ),
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: List.generate(
                    min(selectedNumber, 20),
                    (index) => const Padding(
                      padding: EdgeInsets.all(2),
                      child: Text('⭐', style: TextStyle(fontSize: 17)),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                ElevatedButton.icon(
                  onPressed: speakNumber,
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Listen'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Numbers Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: numbers.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final number = numbers[index];

                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedNumber = number;
                    });
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selectedNumber == number
                          ? const Color(0xFFFFB4A2)
                          : Colors
                                .primaries[index % Colors.primaries.length]
                                .shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '$number',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF49318F),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Math Practice
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFFE5D9FF),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                const Text(
                  '🧮 Math Practice',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF49318F),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$firstNumber ${answer == firstNumber + secondNumber ? '+' : '−'} $secondNumber = ?',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Score: $score',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  children: List.generate(3, (index) {
                    final options = <int>{
                      answer,
                      max(0, answer - 1),
                      answer + 1,
                    }.toList()..sort();

                    return ElevatedButton(
                      onPressed: () => checkAnswer(options[index]),
                      child: Text('${options[index]}'),
                    );
                  }),
                ),
                if (feedback.isNotEmpty)
                  Text(
                    feedback,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF49318F),
                    ),
                  ),
                TextButton(
                  onPressed: generateQuestion,
                  child: const Text('Next Question ➜'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
