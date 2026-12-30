import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BodyPartsScreen extends StatefulWidget {
  const BodyPartsScreen({super.key});

  @override
  State<BodyPartsScreen> createState() => _BodyPartsScreenState();
}

class _BodyPartsScreenState extends State<BodyPartsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentIndex = 0;

  final List<Map<String, String>> bodyParts = [
    {
      'name': 'Eyes',
      'urdu': 'آنکھیں',
      'emoji': '👀',
      'fact': 'We use our eyes to see.',
    },
    {
      'name': 'Ears',
      'urdu': 'کان',
      'emoji': '👂',
      'fact': 'We use our ears to hear.',
    },
    {
      'name': 'Nose',
      'urdu': 'ناک',
      'emoji': '👃',
      'fact': 'We use our nose to smell.',
    },
    {
      'name': 'Mouth',
      'urdu': 'منہ',
      'emoji': '👄',
      'fact': 'We use our mouth to eat and speak.',
    },
    {
      'name': 'Hands',
      'urdu': 'ہاتھ',
      'emoji': '🙌',
      'fact': 'We use our hands to hold things.',
    },
    {
      'name': 'Fingers',
      'urdu': 'انگلیاں',
      'emoji': '🖐️',
      'fact': 'We use our fingers to touch and pick things.',
    },
    {
      'name': 'Legs',
      'urdu': 'ٹانگیں',
      'emoji': '🦵',
      'fact': 'We use our legs to walk and run.',
    },
    {
      'name': 'Feet',
      'urdu': 'پاؤں',
      'emoji': '🦶',
      'fact': 'We use our feet to stand and walk.',
    },
    {
      'name': 'Head',
      'urdu': 'سر',
      'emoji': '🗣️',
      'fact': 'Our head protects our brain.',
    },
    {
      'name': 'Hair',
      'urdu': 'بال',
      'emoji': '💇',
      'fact': 'Hair grows on our head.',
    },
    {
      'name': 'Teeth',
      'urdu': 'دانت',
      'emoji': '🦷',
      'fact': 'We use our teeth to chew food.',
    },
    {
      'name': 'Tongue',
      'urdu': 'زبان',
      'emoji': '👅',
      'fact': 'Our tongue helps us taste food.',
    },
    {
      'name': 'Shoulders',
      'urdu': 'کندھے',
      'emoji': '💪',
      'fact': 'Our shoulders connect our arms to our body.',
    },
    {
      'name': 'Knees',
      'urdu': 'گھٹنے',
      'emoji': '🦵',
      'fact': 'Our knees help us bend our legs.',
    },
    {
      'name': 'Stomach',
      'urdu': 'پیٹ',
      'emoji': '🫃',
      'fact': 'Our stomach helps digest food.',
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
  }

  Future<void> speak(String text) async {
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  void nextPart() {
    setState(() {
      currentIndex = (currentIndex + 1) % bodyParts.length;
    });
  }

  void previousPart() {
    setState(() {
      currentIndex = (currentIndex - 1 + bodyParts.length) % bodyParts.length;
    });
  }

  void startQuiz() {
    final questions = List<Map<String, String>>.from(bodyParts)..shuffle();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            BodyPartsQuizScreen(questions: questions.take(5).toList()),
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
    final part = bodyParts[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Body Parts'),
        centerTitle: true,
        backgroundColor: Colors.pink.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              '${currentIndex + 1} / ${bodyParts.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Text(part['emoji']!, style: const TextStyle(fontSize: 115)),
            const SizedBox(height: 25),
            Text(
              part['name']!,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              part['urdu']!,
              style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              part['fact']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => speak(part['name']!),
              icon: const Icon(Icons.volume_up),
              label: const Text('Listen'),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: previousPart,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: nextPart,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: startQuiz,
                icon: const Icon(Icons.quiz),
                label: const Text('Start Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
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
}

class BodyPartsQuizScreen extends StatefulWidget {
  final List<Map<String, String>> questions;

  const BodyPartsQuizScreen({super.key, required this.questions});

  @override
  State<BodyPartsQuizScreen> createState() => _BodyPartsQuizScreenState();
}

class _BodyPartsQuizScreenState extends State<BodyPartsQuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  String? selectedAnswer;
  bool answered = false;

  late List<String> options;

  @override
  void initState() {
    super.initState();
    prepareOptions();
  }

  void prepareOptions() {
    final correct = widget.questions[currentQuestion]['name']!;

    final others = [
      'Eyes',
      'Ears',
      'Nose',
      'Mouth',
      'Hands',
      'Fingers',
      'Legs',
      'Feet',
      'Head',
      'Hair',
      'Teeth',
      'Tongue',
      'Shoulders',
      'Knees',
      'Stomach',
    ]..remove(correct);

    others.shuffle();
    options = [correct, ...others.take(3)]..shuffle();
  }

  void checkAnswer(String answer) {
    if (answered) return;

    final correct = widget.questions[currentQuestion]['name']!;

    setState(() {
      selectedAnswer = answer;
      answered = true;

      if (answer == correct) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < widget.questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
        prepareOptions();
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => BodyPartsResultScreen(score: score)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Body Parts Quiz'),
        backgroundColor: Colors.pink.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Question ${currentQuestion + 1} of ${widget.questions.length}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Text(question['emoji']!, style: const TextStyle(fontSize: 100)),
            const SizedBox(height: 15),
            const Text(
              'Which body part is this?',
              style: TextStyle(fontSize: 21),
            ),
            const SizedBox(height: 25),
            ...options.map((option) {
              Color buttonColor = Colors.deepPurple.shade100;

              if (answered && option == question['name']) {
                buttonColor = Colors.green.shade300;
              } else if (answered && option == selectedAnswer) {
                buttonColor = Colors.red.shade300;
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(option),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              );
            }),
            const Spacer(),
            if (answered)
              Text(
                selectedAnswer == question['name']
                    ? 'Excellent! Great work! 🌟'
                    : 'Good try! Correct answer: ${question['name']}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 15),
            if (answered)
              ElevatedButton(
                onPressed: nextQuestion,
                child: Text(
                  currentQuestion == widget.questions.length - 1
                      ? 'See Result'
                      : 'Next Question',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class BodyPartsResultScreen extends StatelessWidget {
  final int score;

  const BodyPartsResultScreen({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 85)),
            const Text(
              'Quiz Completed!',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              'Your Score: $score / 5',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 15),
            Text(
              score >= 4
                  ? 'Amazing work! 🌟'
                  : score >= 2
                  ? 'Good effort! 😊'
                  : 'Keep practicing! 💪',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Learning'),
            ),
          ],
        ),
      ),
    );
  }
}
