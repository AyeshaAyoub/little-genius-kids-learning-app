import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key});

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final Random random = Random();

  int currentIndex = 0;
  bool quizStarted = false;
  bool quizFinished = false;
  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  String feedback = '';

  final List<Map<String, String>> transports = [
    {
      'name': 'Car',
      'urdu': 'گاڑی',
      'emoji': '🚗',
      'fact': 'A car is used to travel on roads.',
    },
    {
      'name': 'Bus',
      'urdu': 'بس',
      'emoji': '🚌',
      'fact': 'A bus carries many passengers.',
    },
    {
      'name': 'Bicycle',
      'urdu': 'سائیکل',
      'emoji': '🚲',
      'fact': 'A bicycle has two wheels.',
    },
    {
      'name': 'Motorcycle',
      'urdu': 'موٹر سائیکل',
      'emoji': '🏍️',
      'fact': 'A motorcycle usually has two wheels.',
    },
    {
      'name': 'Train',
      'urdu': 'ریل گاڑی',
      'emoji': '🚆',
      'fact': 'A train travels on railway tracks.',
    },
    {
      'name': 'Airplane',
      'urdu': 'ہوائی جہاز',
      'emoji': '✈️',
      'fact': 'An airplane flies in the sky.',
    },
    {
      'name': 'Helicopter',
      'urdu': 'ہیلی کاپٹر',
      'emoji': '🚁',
      'fact': 'A helicopter can fly and hover.',
    },
    {
      'name': 'Boat',
      'urdu': 'کشتی',
      'emoji': '🚤',
      'fact': 'A boat travels on water.',
    },
    {
      'name': 'Ship',
      'urdu': 'جہاز',
      'emoji': '🚢',
      'fact': 'A ship carries people and goods across water.',
    },
    {
      'name': 'Truck',
      'urdu': 'ٹرک',
      'emoji': '🚚',
      'fact': 'A truck carries heavy goods.',
    },
  ];

  List<Map<String, String>> quizQuestions = [];

  Future<void> speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  void nextTransport() {
    if (currentIndex < transports.length - 1) {
      setState(() => currentIndex++);
    }
  }

  void previousTransport() {
    if (currentIndex > 0) {
      setState(() => currentIndex--);
    }
  }

  void startQuiz() {
    final questions = List<Map<String, String>>.from(transports);
    questions.shuffle(random);

    setState(() {
      quizQuestions = questions.take(5).toList();
      quizStarted = true;
      quizFinished = false;
      questionIndex = 0;
      score = 0;
      selectedAnswer = null;
      feedback = '';
    });
  }

  List<String> getOptions() {
    final correct = quizQuestions[questionIndex]['name']!;

    final others = transports
        .where((item) => item['name'] != correct)
        .map((item) => item['name']!)
        .toList();

    others.shuffle(random);

    final options = [correct, ...others.take(3)];
    options.shuffle(random);

    return options;
  }

  void checkAnswer(String answer) {
    if (selectedAnswer != null) return;

    final correct = quizQuestions[questionIndex]['name']!;

    setState(() {
      selectedAnswer = answer;

      if (answer == correct) {
        score++;
        feedback = 'Excellent! Correct answer!';
      } else {
        feedback = 'Good try! Correct answer is $correct.';
      }
    });
  }

  void nextQuestion() {
    if (questionIndex < quizQuestions.length - 1) {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
        feedback = '';
      });
    } else {
      setState(() => quizFinished = true);
    }
  }

  void backToLearning() {
    setState(() {
      quizStarted = false;
      quizFinished = false;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (quizStarted) return buildQuizScreen();

    final transport = transports[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transport'),
        centerTitle: true,
        backgroundColor: const Color(0xFFD6EAF8),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEAF6FF), Color(0xFFD6EAF8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const Text(
              'Learn About Transport!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF246A9A),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        transport['emoji']!,
                        style: const TextStyle(fontSize: 105),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        transport['name']!,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF246A9A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        transport['urdu']!,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(fontSize: 27),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        transport['fact']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 17),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () => speak(transport['name']!),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('Listen'),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${currentIndex + 1} / ${transports.length}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex == 0 ? null : previousTransport,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex == transports.length - 1
                        ? null
                        : nextTransport,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: startQuiz,
                icon: const Icon(Icons.quiz),
                label: const Text('Start Transport Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF246A9A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildQuizScreen() {
    if (quizFinished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Results')),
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
                  'Your Score: $score / 5',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  score >= 4
                      ? 'Excellent work! Keep it up!'
                      : 'Good effort! Keep practicing!',
                  style: const TextStyle(fontSize: 19),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: startQuiz,
                  child: const Text('Play Again'),
                ),
                ElevatedButton(
                  onPressed: backToLearning,
                  child: const Text('Back to Transport'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = quizQuestions[questionIndex];
    final options = getOptions();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transport Quiz'),
        backgroundColor: const Color(0xFFD6EAF8),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: backToLearning,
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        color: const Color(0xFFEAF6FF),
        child: Column(
          children: [
            Text(
              'Question ${questionIndex + 1} / 5',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(question['emoji']!, style: const TextStyle(fontSize: 100)),
            const SizedBox(height: 15),
            const Text(
              'What is this transport called?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            ...options.map((option) {
              Color buttonColor = Colors.white;

              if (selectedAnswer != null && option == question['name']) {
                buttonColor = Colors.green.shade200;
              } else if (selectedAnswer == option) {
                buttonColor = Colors.red.shade200;
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: selectedAnswer == null
                      ? () => checkAnswer(option)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),
            const SizedBox(height: 10),
            if (feedback.isNotEmpty)
              Text(
                feedback,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const Spacer(),
            if (selectedAnswer != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF246A9A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: Text(
                    questionIndex == 4 ? 'See Results' : 'Next Question',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
