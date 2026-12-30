import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BirdsScreen extends StatefulWidget {
  const BirdsScreen({super.key});

  @override
  State<BirdsScreen> createState() => _BirdsScreenState();
}

class _BirdsScreenState extends State<BirdsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentIndex = 0;

  final List<Map<String, String>> birds = [
    {
      'name': 'Parrot',
      'urdu': 'طوطا',
      'emoji': '🦜',
      'fact': 'Parrots can imitate human sounds and voices.',
    },
    {
      'name': 'Duck',
      'urdu': 'بطخ',
      'emoji': '🦆',
      'fact': 'Ducks have waterproof feathers and webbed feet.',
    },
    {
      'name': 'Peacock',
      'urdu': 'مور',
      'emoji': '🦚',
      'fact': 'Peacocks are famous for their beautiful colorful feathers.',
    },
    {
      'name': 'Eagle',
      'urdu': 'عقاب',
      'emoji': '🦅',
      'fact': 'Eagles have very sharp eyesight.',
    },
    {
      'name': 'Owl',
      'urdu': 'اُلّو',
      'emoji': '🦉',
      'fact': 'Owls can turn their heads up to about 270 degrees.',
    },
    {
      'name': 'Pigeon',
      'urdu': 'کبوتر',
      'emoji': '🕊️',
      'fact': 'Pigeons are known for their navigation skills.',
    },
    {
      'name': 'Sparrow',
      'urdu': 'چڑیا',
      'emoji': '🐦',
      'fact': 'Sparrows are small birds that often live near people.',
    },
    {
      'name': 'Flamingo',
      'urdu': 'فلیمنگو',
      'emoji': '🦩',
      'fact': 'Flamingos get their pink color from their food.',
    },
    {
      'name': 'Penguin',
      'urdu': 'پینگوئن',
      'emoji': '🐧',
      'fact': 'Penguins cannot fly but they are excellent swimmers.',
    },
    {'name': 'Hen', 'urdu': 'مرغی', 'emoji': '🐔', 'fact': 'Hens lay eggs.'},
  ];

  @override
  void initState() {
    super.initState();
    setupVoice();
  }

  Future<void> setupVoice() async {
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.1);
    await flutterTts.setVolume(1.0);
  }

  Future<void> speakEnglish(String name) async {
    await flutterTts.stop();
    await flutterTts.setLanguage('en-US');
    await flutterTts.speak(name);
  }

  Future<void> speakUrdu(String name) async {
    await flutterTts.stop();
    await flutterTts.setLanguage('ur-PK');
    await flutterTts.speak(name);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bird = birds[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text(
          'Birds World 🐦',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF8E7),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Text(
              'Meet Beautiful Birds!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7657D5),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Bird ${currentIndex + 1} of ${birds.length}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD9F3FF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 210,
                    child: Center(
                      child: Text(
                        bird['emoji']!,
                        style: const TextStyle(fontSize: 120),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    bird['name']!,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    bird['urdu']!,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 18),

                  ElevatedButton.icon(
                    onPressed: () => speakEnglish(bird['name']!),
                    icon: const Icon(Icons.volume_up),
                    label: const Text('Listen English'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () => speakUrdu(bird['urdu']!),
                    icon: const Icon(Icons.volume_up),
                    label: const Text('اردو سنیں'),
                  ),
                  const SizedBox(height: 18),

                  const Text(
                    'Did You Know? 💡',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bird['fact']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: currentIndex == 0
                      ? null
                      : () {
                          setState(() => currentIndex--);
                        },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
                ElevatedButton.icon(
                  onPressed: currentIndex == birds.length - 1
                      ? null
                      : () {
                          setState(() => currentIndex++);
                        },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BirdsQuizScreen(birds: birds),
                    ),
                  );
                },
                icon: const Icon(Icons.quiz),
                label: const Text('Start Birds Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7657D5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// BIRDS QUIZ

class BirdsQuizScreen extends StatefulWidget {
  final List<Map<String, String>> birds;

  const BirdsQuizScreen({super.key, required this.birds});

  @override
  State<BirdsQuizScreen> createState() => _BirdsQuizScreenState();
}

class _BirdsQuizScreenState extends State<BirdsQuizScreen> {
  late List<Map<String, String>> questions;
  List<String> options = [];

  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  bool answered = false;

  @override
  void initState() {
    super.initState();
    prepareQuiz();
  }

  void prepareQuiz() {
    questions = List<Map<String, String>>.from(widget.birds)..shuffle(Random());

    questions = questions.take(5).toList();
    prepareOptions();
  }

  void prepareOptions() {
    final correct = questions[questionIndex]['name']!;

    options =
        widget.birds
            .map((bird) => bird['name']!)
            .where((name) => name != correct)
            .toList()
          ..shuffle(Random());

    options = options.take(3).toList();
    options.add(correct);
    options.shuffle(Random());
  }

  void selectAnswer(String answer) {
    if (answered) return;

    setState(() {
      selectedAnswer = answer;
      answered = true;

      if (answer == questions[questionIndex]['name']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      questionIndex++;
      selectedAnswer = null;
      answered = false;

      if (questionIndex < questions.length) {
        prepareOptions();
      }
    });
  }

  void restartQuiz() {
    setState(() {
      questionIndex = 0;
      score = 0;
      selectedAnswer = null;
      answered = false;
      prepareQuiz();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questionIndex >= questions.length) {
      return Scaffold(
        backgroundColor: const Color(0xFFFFF8E7),
        appBar: AppBar(
          title: const Text('Quiz Result'),
          backgroundColor: const Color(0xFFFFF8E7),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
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
                    color: Color(0xFF7657D5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  score == 5
                      ? 'Excellent! You are a bird expert! 🌟'
                      : score >= 3
                      ? 'Great work! Keep learning! 👏'
                      : 'Good try! Practice again! 💪',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: restartQuiz,
                  child: const Text('Play Again'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to Birds'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = questions[questionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Birds Quiz 🐦'),
        backgroundColor: const Color(0xFFFFF8E7),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Question ${questionIndex + 1} of 5',
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: Center(
                child: Text(
                  question['emoji']!,
                  style: const TextStyle(fontSize: 120),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Which bird is this?',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ...options.map((option) {
              Color buttonColor = Colors.white;

              if (answered && option == question['name']) {
                buttonColor = Colors.green.shade200;
              } else if (answered && option == selectedAnswer) {
                buttonColor = Colors.red.shade200;
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(15),
                  ),
                  onPressed: () => selectAnswer(option),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),

            if (answered) ...[
              const SizedBox(height: 10),
              Text(
                selectedAnswer == question['name']
                    ? 'Correct Answer! Great Work! 🎉'
                    : 'Correct answer: ${question['name']}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: nextQuestion,
                child: Text(
                  questionIndex == 4 ? 'See Result' : 'Next Question',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
