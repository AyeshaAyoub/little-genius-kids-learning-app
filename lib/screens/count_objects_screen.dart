import 'dart:math';

import 'package:flutter/material.dart';

class CountObjectsScreen extends StatefulWidget {
  const CountObjectsScreen({super.key});

  @override
  State<CountObjectsScreen> createState() => _CountObjectsScreenState();
}

class _CountObjectsScreenState extends State<CountObjectsScreen> {
  final Random random = Random();

  final List<String> objectEmojis = [
    '🍎',
    '🍌',
    '⭐',
    '🐶',
    '🐱',
    '🍓',
    '⚽',
    '🦋',
  ];

  late String selectedObject;
  late int correctAnswer;
  late List<int> options;

  int score = 0;
  int questionNumber = 1;

  bool answered = false;
  bool isCorrect = false;
  bool gameCompleted = false;

  @override
  void initState() {
    super.initState();
    prepareQuestion();
  }

  void prepareQuestion() {
    selectedObject = objectEmojis[random.nextInt(objectEmojis.length)];

    correctAnswer = random.nextInt(8) + 3;

    options = [correctAnswer];

    while (options.length < 4) {
      int number = random.nextInt(10) + 1;

      if (!options.contains(number)) {
        options.add(number);
      }
    }

    options.shuffle();

    answered = false;
    isCorrect = false;
  }

  void checkAnswer(int selectedNumber) {
    if (answered) return;

    setState(() {
      answered = true;
      isCorrect = selectedNumber == correctAnswer;

      if (isCorrect) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (questionNumber == 10) {
      setState(() {
        gameCompleted = true;
      });
    } else {
      setState(() {
        questionNumber++;
        prepareQuestion();
      });
    }
  }

  void restartGame() {
    setState(() {
      score = 0;
      questionNumber = 1;
      gameCompleted = false;
      prepareQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Count Objects 🔢'),
        backgroundColor: const Color(0xFFFFB4A2),
      ),
      body: gameCompleted ? buildResultScreen() : buildGameScreen(),
    );
  }

  Widget buildGameScreen() {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          Text(
            'Question: $questionNumber / 10',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            '⭐ Score: $score',
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF7657D5),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Count the objects!',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49318F),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 15,
                children: List.generate(
                  correctAnswer,
                  (index) => Text(
                    selectedObject,
                    style: const TextStyle(fontSize: 38),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'How many objects do you see?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: GridView.builder(
              itemCount: options.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final number = options[index];

                Color tileColor = const Color(0xFFA0C4FF);

                if (answered && number == correctAnswer) {
                  tileColor = const Color(0xFF9BE7C4);
                } else if (answered && number != correctAnswer) {
                  tileColor = const Color(0xFFFFB4A2);
                }

                return GestureDetector(
                  onTap: () => checkAnswer(number),
                  child: Container(
                    decoration: BoxDecoration(
                      color: tileColor,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        '$number',
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (answered) ...[
            Text(
              isCorrect
                  ? 'Amazing! Correct Answer! ⭐'
                  : 'Good try! Correct answer is $correctAnswer.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49318F),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: nextQuestion,
              child: Text(
                questionNumber == 10
                    ? 'See Final Result 🏆'
                    : 'Next Question ➡️',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget buildResultScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🏆', style: TextStyle(fontSize: 75)),

            const SizedBox(height: 15),

            const Text(
              'Game Completed!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49318F),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              '$score / 10',
              style: const TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7657D5),
              ),
            ),

            const Text('Your Final Score ⭐', style: TextStyle(fontSize: 19)),

            const SizedBox(height: 20),

            Text(
              score >= 8
                  ? 'Amazing! You are a Counting Star! 🌟'
                  : score >= 5
                  ? 'Great effort! Keep learning! 😊'
                  : 'Good try! Practice makes you better! 💪',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: restartGame,
              icon: const Icon(Icons.refresh),
              label: const Text('Play Again'),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back to Games'),
            ),
          ],
        ),
      ),
    );
  }
}
