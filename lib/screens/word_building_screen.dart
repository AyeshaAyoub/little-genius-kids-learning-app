import 'dart:math';

import 'package:flutter/material.dart';

class WordBuildingScreen extends StatefulWidget {
  const WordBuildingScreen({super.key});

  @override
  State<WordBuildingScreen> createState() => _WordBuildingScreenState();
}

class _WordBuildingScreenState extends State<WordBuildingScreen> {
  final Random random = Random();

  final List<Map<String, String>> words = [
    {'word': 'APPLE', 'emoji': '🍎'},
    {'word': 'BALL', 'emoji': '⚽'},
    {'word': 'CAT', 'emoji': '🐱'},
    {'word': 'DOG', 'emoji': '🐶'},
    {'word': 'FISH', 'emoji': '🐟'},
    {'word': 'BOOK', 'emoji': '📚'},
    {'word': 'STAR', 'emoji': '⭐'},
    {'word': 'CAKE', 'emoji': '🎂'},
    {'word': 'MOON', 'emoji': '🌙'},
    {'word': 'BIRD', 'emoji': '🐦'},
  ];

  int questionNumber = 1;
  int score = 0;

  late Map<String, String> currentQuestion;
  late List<String> letters;

  List<int> selectedIndices = [];

  bool answered = false;
  bool isCorrect = false;
  bool gameCompleted = false;

  @override
  void initState() {
    super.initState();
    prepareQuestion();
  }

  void prepareQuestion() {
    currentQuestion = words[questionNumber - 1];

    letters = currentQuestion['word']!.split('');
    letters.shuffle(random);

    selectedIndices = [];
    answered = false;
    isCorrect = false;
  }

  String get formedWord {
    return selectedIndices.map((i) => letters[i]).join();
  }

  void selectLetter(int index) {
    if (answered || selectedIndices.contains(index)) return;

    setState(() {
      selectedIndices.add(index);
    });
  }

  void removeLetter(int index) {
    if (answered) return;

    setState(() {
      selectedIndices.remove(index);
    });
  }

  void checkAnswer() {
    if (formedWord.length != currentQuestion['word']!.length) {
      return;
    }

    setState(() {
      answered = true;
      isCorrect = formedWord == currentQuestion['word'];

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
      questionNumber = 1;
      score = 0;
      gameCompleted = false;
      prepareQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Word Building 🧩'),
        backgroundColor: const Color(0xFFCDB4DB),
      ),
      body: gameCompleted ? buildResultScreen() : buildGameScreen(),
    );
  }

  Widget buildGameScreen() {
    return SingleChildScrollView(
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

          const SizedBox(height: 25),

          const Text(
            'Make the Correct Word!',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49318F),
            ),
          ),

          const SizedBox(height: 25),

          Text(currentQuestion['emoji']!, style: const TextStyle(fontSize: 85)),

          const SizedBox(height: 12),

          const Text(
            'Select letters in the correct order',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17),
          ),

          const SizedBox(height: 25),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: selectedIndices.isEmpty
                  ? [
                      const Text(
                        'Your word will appear here',
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    ]
                  : selectedIndices.map((index) {
                      return GestureDetector(
                        onTap: () => removeLetter(index),
                        child: Container(
                          width: 43,
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFFBDB2FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            letters[index],
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
            ),
          ),

          const SizedBox(height: 25),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: List.generate(letters.length, (index) {
              final used = selectedIndices.contains(index);

              return GestureDetector(
                onTap: () => selectLetter(index),
                child: Container(
                  width: 55,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: used
                        ? Colors.grey.shade300
                        : const Color(0xFFA0C4FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    letters[index],
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 25),

          if (!answered) ...[
            ElevatedButton(
              onPressed: selectedIndices.length == letters.length
                  ? checkAnswer
                  : null,
              child: const Text('Check Answer ✓'),
            ),

            TextButton(
              onPressed: () {
                setState(() {
                  selectedIndices = [];
                });
              },
              child: const Text('Clear Letters ↻'),
            ),
          ],

          if (answered) ...[
            Text(
              isCorrect
                  ? 'Amazing! Correct Word! ⭐'
                  : 'Good try! Correct word: ${currentQuestion['word']}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49318F),
              ),
            ),

            const SizedBox(height: 15),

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
                  ? 'Excellent! Word Master! 🌟'
                  : score >= 5
                  ? 'Great effort! Keep learning! 😊'
                  : 'Good try! Practice makes you better! 💪',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: restartGame,
              icon: const Icon(Icons.refresh),
              label: const Text('Play Again'),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Games'),
            ),
          ],
        ),
      ),
    );
  }
}
