import 'dart:math';

import 'package:flutter/material.dart';

class FindLetterScreen extends StatefulWidget {
  const FindLetterScreen({super.key});

  @override
  State<FindLetterScreen> createState() => _FindLetterScreenState();
}

class _FindLetterScreenState extends State<FindLetterScreen> {
  final Random random = Random();

  final List<String> alphabet = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
  ];

  late String targetLetter;
  late List<String> options;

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
    targetLetter = alphabet[random.nextInt(alphabet.length)];

    List<String> choices = [targetLetter];

    while (choices.length < 4) {
      String letter = alphabet[random.nextInt(alphabet.length)];

      if (!choices.contains(letter)) {
        choices.add(letter);
      }
    }

    choices.shuffle();

    options = choices;
    answered = false;
    isCorrect = false;
  }

  void checkAnswer(String selectedLetter) {
    if (answered) return;

    setState(() {
      answered = true;
      isCorrect = selectedLetter == targetLetter;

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
        title: const Text('Find the Letter 🔎'),
        backgroundColor: const Color(0xFF9BE7C4),
      ),

      body: gameCompleted ? buildResultScreen() : buildGameScreen(),
    );
  }

  Widget buildGameScreen() {
    return Padding(
      padding: const EdgeInsets.all(20),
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

          const SizedBox(height: 35),

          const Text(
            'Can you find this letter?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49318F),
            ),
          ),

          const SizedBox(height: 20),

          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFFFD166),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Text(
                targetLetter,
                style: const TextStyle(
                  fontSize: 65,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Tap the matching letter!',
            style: TextStyle(fontSize: 17),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              itemCount: options.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, index) {
                final letter = options[index];

                Color tileColor = const Color(0xFFA0C4FF);

                if (answered && letter == targetLetter) {
                  tileColor = const Color(0xFF9BE7C4);
                } else if (answered && letter != targetLetter) {
                  tileColor = const Color(0xFFFFB4A2);
                }

                return GestureDetector(
                  onTap: () => checkAnswer(letter),
                  child: Container(
                    decoration: BoxDecoration(
                      color: tileColor,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Center(
                      child: Text(
                        letter,
                        style: const TextStyle(
                          fontSize: 45,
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
                  ? 'Excellent! Correct Answer! ⭐'
                  : 'Good try! Correct letter is $targetLetter.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49318F),
              ),
            ),

            const SizedBox(height: 12),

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
                  ? 'Amazing! You are a Letter Star! 🌟'
                  : score >= 5
                  ? 'Great effort! Keep learning! 😊'
                  : 'Good try! Practice makes you better! 💪',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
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
