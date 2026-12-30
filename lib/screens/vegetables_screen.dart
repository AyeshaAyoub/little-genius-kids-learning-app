import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VegetablesScreen extends StatefulWidget {
  const VegetablesScreen({super.key});

  @override
  State<VegetablesScreen> createState() => _VegetablesScreenState();
}

class _VegetablesScreenState extends State<VegetablesScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentIndex = 0;

  final List<Map<String, String>> vegetables = [
    {
      'name': 'Carrot',
      'urdu': 'گاجر',
      'emoji': '🥕',
      'fact': 'Carrots are rich in vitamin A.',
    },
    {
      'name': 'Potato',
      'urdu': 'آلو',
      'emoji': '🥔',
      'fact': 'Potatoes grow underground.',
    },
    {
      'name': 'Tomato',
      'urdu': 'ٹماٹر',
      'emoji': '🍅',
      'fact': 'Tomatoes are juicy and used in many dishes.',
    },
    {
      'name': 'Onion',
      'urdu': 'پیاز',
      'emoji': '🧅',
      'fact': 'Onions can make our eyes water.',
    },
    {
      'name': 'Cucumber',
      'urdu': 'کھیرا',
      'emoji': '🥒',
      'fact': 'Cucumbers contain lots of water.',
    },
    {
      'name': 'Spinach',
      'urdu': 'پالک',
      'emoji': '🌿',
      'fact': 'Spinach is a green leafy vegetable.',
    },
    {
      'name': 'Cauliflower',
      'urdu': 'پھول گوبھی',
      'emoji': '🥗',
      'fact': 'Cauliflower is made of many tiny flower buds.',
    },
    {
      'name': 'Cabbage',
      'urdu': 'بند گوبھی',
      'emoji': '🥬',
      'fact': 'Cabbage has many layers of leaves.',
    },
    {
      'name': 'Broccoli',
      'urdu': 'بروکلی',
      'emoji': '🥦',
      'fact': 'Broccoli is full of useful nutrients.',
    },
    {
      'name': 'Eggplant',
      'urdu': 'بینگن',
      'emoji': '🍆',
      'fact': 'Eggplant usually has shiny purple skin.',
    },
    {
      'name': 'Peas',
      'urdu': 'مٹر',
      'emoji': '🫛',
      'fact': 'Peas grow inside green pods.',
    },
    {
      'name': 'Corn',
      'urdu': 'مکئی',
      'emoji': '🌽',
      'fact': 'Corn grows on tall plants.',
    },
    {
      'name': 'Capsicum',
      'urdu': 'شملہ مرچ',
      'emoji': '🫑',
      'fact': 'Capsicum comes in different colors.',
    },
    {
      'name': 'Radish',
      'urdu': 'مولی',
      'emoji': '🫜',
      'fact': 'Radishes grow underground.',
    },
    {
      'name': 'Pumpkin',
      'urdu': 'کدو',
      'emoji': '🎃',
      'fact': 'Pumpkins are large and have seeds inside.',
    },
  ];

  @override
  void initState() {
    super.initState();
    setupVoice();
  }

  Future<void> setupVoice() async {
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.1);
    await flutterTts.setVolume(1.0);
  }

  Future<void> speak(String text, String language) async {
    await flutterTts.stop();
    await flutterTts.setLanguage(language);
    await flutterTts.speak(text);
  }

  void startQuiz() {
    final questions = List<int>.generate(vegetables.length, (i) => i)
      ..shuffle(Random());

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VegetableQuizScreen(
          vegetables: vegetables,
          questions: questions.take(5).toList(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vegetable = vegetables[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vegetables Learning'),
        backgroundColor: Colors.green.shade100,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              '${currentIndex + 1} / ${vegetables.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      vegetable['emoji']!,
                      style: const TextStyle(fontSize: 110),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      vegetable['name']!,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      vegetable['urdu']!,
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        vegetable['fact']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 17),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => speak(vegetable['name']!, 'en-US'),
                          icon: const Icon(Icons.volume_up),
                          label: const Text('English'),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => speak(vegetable['urdu']!, 'ur-PK'),
                          icon: const Icon(Icons.volume_up),
                          label: const Text('Urdu'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentIndex == 0
                      ? null
                      : () => setState(() => currentIndex--),
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: currentIndex == vegetables.length - 1
                      ? null
                      : () => setState(() => currentIndex++),
                  child: const Text('Next'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: startQuiz,
                icon: const Icon(Icons.quiz),
                label: const Text('Start Vegetable Quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VegetableQuizScreen extends StatefulWidget {
  final List<Map<String, String>> vegetables;
  final List<int> questions;

  const VegetableQuizScreen({
    super.key,
    required this.vegetables,
    required this.questions,
  });

  @override
  State<VegetableQuizScreen> createState() => _VegetableQuizScreenState();
}

class _VegetableQuizScreenState extends State<VegetableQuizScreen> {
  int questionIndex = 0;
  int score = 0;
  int? selectedAnswer;
  bool answered = false;
  late List<int> currentOptions;

  List<int> generateOptions() {
    final correctIndex = widget.questions[questionIndex];
    final random = Random();
    final choices = <int>[correctIndex];

    while (choices.length < 4) {
      final candidate = random.nextInt(widget.vegetables.length);
      if (!choices.contains(candidate)) choices.add(candidate);
    }

    choices.shuffle(random);
    return choices;
  }

  @override
  void initState() {
    super.initState();
    currentOptions = generateOptions();
  }

  void checkAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (index == widget.questions[questionIndex]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (questionIndex < widget.questions.length - 1) {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
        answered = false;
        currentOptions = generateOptions();
      });
    } else {
      setState(() => questionIndex++);
    }
  }

  void restartQuiz() {
    final newQuestions = List<int>.generate(widget.vegetables.length, (i) => i)
      ..shuffle(Random());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => VegetableQuizScreen(
          vegetables: widget.vegetables,
          questions: newQuestions.take(5).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (questionIndex >= widget.questions.length) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🏆', style: TextStyle(fontSize: 85)),
                const Text(
                  'Quiz Completed!',
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                Text(
                  'Your Score: $score / ${widget.questions.length}',
                  style: const TextStyle(fontSize: 23),
                ),
                const SizedBox(height: 15),
                Text(
                  score >= 4
                      ? 'Excellent work! 🌟'
                      : 'Good try! Keep learning! 😊',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: restartQuiz,
                  child: const Text('Play Again'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to Vegetables'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final correctIndex = widget.questions[questionIndex];
    final correctVegetable = widget.vegetables[correctIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vegetable Quiz'),
        backgroundColor: Colors.green.shade100,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Question ${questionIndex + 1} / ${widget.questions.length}',
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            const Text(
              'Which vegetable is this?',
              style: TextStyle(fontSize: 23),
            ),
            const SizedBox(height: 20),
            Text(
              correctVegetable['emoji']!,
              style: const TextStyle(fontSize: 100),
            ),
            const SizedBox(height: 25),
            ...currentOptions.map((option) {
              Color? buttonColor;

              if (answered && option == correctIndex) {
                buttonColor = Colors.green.shade200;
              } else if (answered && option == selectedAnswer) {
                buttonColor = Colors.red.shade200;
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    padding: const EdgeInsets.all(14),
                  ),
                  onPressed: answered ? null : () => checkAnswer(option),
                  child: Text(
                    widget.vegetables[option]['name']!,
                    style: const TextStyle(fontSize: 19, color: Colors.black),
                  ),
                ),
              );
            }),
            if (answered) ...[
              const SizedBox(height: 10),
              Text(
                selectedAnswer == correctIndex
                    ? 'Correct! Great work! 🎉'
                    : 'Not quite! Correct answer: ${correctVegetable['name']}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: nextQuestion,
                child: Text(
                  questionIndex == widget.questions.length - 1
                      ? 'See Result'
                      : 'Next Question',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
