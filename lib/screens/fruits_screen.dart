import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FruitsScreen extends StatefulWidget {
  const FruitsScreen({super.key});

  @override
  State<FruitsScreen> createState() => _FruitsScreenState();
}

class _FruitsScreenState extends State<FruitsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentIndex = 0;

  final List<Map<String, String>> fruits = [
    {
      'name': 'Apple',
      'urdu': 'سیب',
      'emoji': '🍎',
      'fact': 'Apples are crunchy and grow on trees.',
    },
    {
      'name': 'Banana',
      'urdu': 'کیلا',
      'emoji': '🍌',
      'fact': 'Bananas are soft and rich in energy.',
    },
    {
      'name': 'Mango',
      'urdu': 'آم',
      'emoji': '🥭',
      'fact': 'Mango is known as the king of fruits.',
    },
    {
      'name': 'Orange',
      'urdu': 'مالٹا',
      'emoji': '🍊',
      'fact': 'Oranges are juicy and contain vitamin C.',
    },
    {
      'name': 'Grapes',
      'urdu': 'انگور',
      'emoji': '🍇',
      'fact': 'Grapes grow together in bunches.',
    },
    {
      'name': 'Strawberry',
      'urdu': 'اسٹرابیری',
      'emoji': '🍓',
      'fact': 'Strawberries have tiny seeds on their skin.',
    },
    {
      'name': 'Watermelon',
      'urdu': 'تربوز',
      'emoji': '🍉',
      'fact': 'Watermelon has a lot of water inside.',
    },
    {
      'name': 'Pineapple',
      'urdu': 'انناس',
      'emoji': '🍍',
      'fact': 'Pineapples have a spiky outer skin.',
    },
    {
      'name': 'Guava',
      'urdu': 'امرود',
      'emoji': '🥝',
      'fact': 'Guava can have pink or white flesh.',
    },
    {
      'name': 'Papaya',
      'urdu': 'پپیتا',
      'emoji': '🍈',
      'fact': 'Papaya has soft orange flesh when ripe.',
    },
    {
      'name': 'Pomegranate',
      'urdu': 'انار',
      'emoji': '',
      'fact': 'Pomegranate contains many juicy red seeds.',
    },
    {
      'name': 'Peach',
      'urdu': 'آڑو',
      'emoji': '🍑',
      'fact': 'Peaches have soft, fuzzy skin.',
    },
    {
      'name': 'Cherry',
      'urdu': 'چیری',
      'emoji': '🍒',
      'fact': 'Cherries are small and usually sweet.',
    },
    {
      'name': 'Pear',
      'urdu': 'ناشپاتی',
      'emoji': '🍐',
      'fact': 'Pears are juicy and sweet fruits.',
    },
    {
      'name': 'Coconut',
      'urdu': 'ناریل',
      'emoji': '🥥',
      'fact': 'Coconuts have hard shells and coconut water.',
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

  void nextFruit() {
    if (currentIndex < fruits.length - 1) {
      setState(() => currentIndex++);
    }
  }

  void previousFruit() {
    if (currentIndex > 0) {
      setState(() => currentIndex--);
    }
  }

  void startQuiz() {
    final questions = List<int>.generate(fruits.length, (i) => i)
      ..shuffle(Random());

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FruitQuizScreen(
          fruits: fruits,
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
    final fruit = fruits[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fruits Learning'),
        backgroundColor: Colors.orange.shade100,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              '${currentIndex + 1} / ${fruits.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FruitPicture(
                      name: fruit['name']!,
                      emoji: fruit['emoji']!,
                      size: 130,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      fruit['name']!,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      fruit['urdu']!,
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        fruit['fact']!,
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
                          onPressed: () => speak(fruit['name']!, 'en-US'),
                          icon: const Icon(Icons.volume_up),
                          label: const Text('English'),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => speak(fruit['urdu']!, 'ur-PK'),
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
                  onPressed: currentIndex == 0 ? null : previousFruit,
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: currentIndex == fruits.length - 1
                      ? null
                      : nextFruit,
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
                label: const Text('Start Fruit Quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Fruit pictures

class FruitPicture extends StatelessWidget {
  final String name;
  final String emoji;
  final double size;

  const FruitPicture({
    super.key,
    required this.name,
    required this.emoji,
    this.size = 110,
  });

  @override
  Widget build(BuildContext context) {
    if (name == 'Pomegranate') {
      return PomegranateIcon(size: size);
    }

    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Text(emoji, style: TextStyle(fontSize: size * 0.78)),
      ),
    );
  }
}

// Custom Pomegranate Design

class PomegranateIcon extends StatelessWidget {
  final double size;

  const PomegranateIcon({super.key, this.size = 130});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: PomegranatePainter()),
    );
  }
}

class PomegranatePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 130;
    canvas.save();
    canvas.scale(scale);

    final fruitPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.4, -0.5),
        radius: 0.9,
        colors: [Color(0xFFFF9999), Color(0xFFEF243B), Color(0xFFB00020)],
      ).createShader(const Rect.fromLTWH(12, 30, 106, 100));

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.13)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    canvas.drawOval(const Rect.fromLTWH(20, 110, 90, 10), shadowPaint);

    // Leaves
    final leafPaint = Paint()..color = const Color(0xFF388E3C);

    final leafPath = Path()
      ..moveTo(62, 30)
      ..quadraticBezierTo(35, 0, 20, 15)
      ..quadraticBezierTo(38, 35, 62, 30)
      ..close();

    canvas.drawPath(leafPath, leafPaint);

    final leafPath2 = Path()
      ..moveTo(67, 30)
      ..quadraticBezierTo(90, 0, 108, 12)
      ..quadraticBezierTo(95, 32, 67, 30)
      ..close();

    canvas.drawPath(leafPath2, leafPaint);

    // Fruit body
    final bodyPath = Path()
      ..moveTo(65, 37)
      ..cubicTo(25, 25, 10, 53, 17, 88)
      ..cubicTo(22, 119, 42, 127, 65, 123)
      ..cubicTo(88, 127, 108, 119, 113, 88)
      ..cubicTo(120, 53, 105, 25, 65, 37)
      ..close();

    canvas.drawPath(bodyPath, fruitPaint);

    // Red crown
    final crownPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFF7777), Color(0xFFB00020)],
      ).createShader(const Rect.fromLTWH(40, 8, 50, 35));

    final crownPath = Path()
      ..moveTo(43, 43)
      ..lineTo(39, 17)
      ..lineTo(51, 27)
      ..lineTo(61, 7)
      ..lineTo(69, 27)
      ..lineTo(83, 15)
      ..lineTo(78, 44)
      ..close();

    canvas.drawPath(crownPath, crownPaint);

    // Highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.28)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      const Rect.fromLTWH(28, 43, 35, 55),
      3.5,
      1.2,
      false,
      highlightPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Fruit Quiz

class FruitQuizScreen extends StatefulWidget {
  final List<Map<String, String>> fruits;
  final List<int> questions;

  const FruitQuizScreen({
    super.key,
    required this.fruits,
    required this.questions,
  });

  @override
  State<FruitQuizScreen> createState() => _FruitQuizScreenState();
}

class _FruitQuizScreenState extends State<FruitQuizScreen> {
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
      final candidate = random.nextInt(widget.fruits.length);
      if (!choices.contains(candidate)) {
        choices.add(candidate);
      }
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

    final correctIndex = widget.questions[questionIndex];

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (index == correctIndex) {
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
      setState(() {
        questionIndex++;
      });
    }
  }

  void restartQuiz() {
    final newQuestions = List<int>.generate(widget.fruits.length, (i) => i)
      ..shuffle(Random());

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => FruitQuizScreen(
          fruits: widget.fruits,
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
                  child: const Text('Back to Fruits'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final correctIndex = widget.questions[questionIndex];
    final correctFruit = widget.fruits[correctIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fruit Quiz'),
        backgroundColor: Colors.orange.shade100,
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
            const Text('Which fruit is this?', style: TextStyle(fontSize: 23)),
            const SizedBox(height: 20),
            FruitPicture(
              name: correctFruit['name']!,
              emoji: correctFruit['emoji']!,
              size: 120,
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
                    widget.fruits[option]['name']!,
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
                    : 'Not quite! Correct answer: ${correctFruit['name']}',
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
