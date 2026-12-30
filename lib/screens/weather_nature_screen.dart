import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class WeatherNatureScreen extends StatefulWidget {
  const WeatherNatureScreen({super.key});

  @override
  State<WeatherNatureScreen> createState() => _WeatherNatureScreenState();
}

class _WeatherNatureScreenState extends State<WeatherNatureScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final Random random = Random();

  int currentIndex = 0;
  bool quizStarted = false;
  bool quizFinished = false;
  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  String feedback = '';

  final List<Map<String, String>> topics = [
    {
      'name': 'Sun',
      'urdu': 'سورج',
      'emoji': '☀️',
      'fact': 'The Sun gives us light and heat.',
    },
    {
      'name': 'Moon',
      'urdu': 'چاند',
      'emoji': '🌙',
      'fact': 'The Moon shines at night.',
    },
    {
      'name': 'Stars',
      'urdu': 'ستارے',
      'emoji': '⭐',
      'fact': 'Stars shine in the night sky.',
    },
    {
      'name': 'Clouds',
      'urdu': 'بادل',
      'emoji': '☁️',
      'fact': 'Clouds are made of tiny water droplets or ice crystals.',
    },
    {
      'name': 'Rain',
      'urdu': 'بارش',
      'emoji': '🌧️',
      'fact': 'Rain falls from clouds.',
    },
    {
      'name': 'Rainbow',
      'urdu': 'قوس و قزح',
      'emoji': '🌈',
      'fact': 'A rainbow appears when sunlight shines through water droplets.',
    },
    {
      'name': 'Wind',
      'urdu': 'ہوا',
      'emoji': '💨',
      'fact': 'Wind is moving air.',
    },
    {
      'name': 'Snow',
      'urdu': 'برف',
      'emoji': '❄️',
      'fact': 'Snow falls from clouds in cold weather.',
    },
    {
      'name': 'Tree',
      'urdu': 'درخت',
      'emoji': '🌳',
      'fact': 'Trees give us shade and help clean the air.',
    },
    {
      'name': 'Flower',
      'urdu': 'پھول',
      'emoji': '🌸',
      'fact': 'Flowers come in many beautiful colors.',
    },
  ];

  List<Map<String, String>> quizQuestions = [];

  Future<void> speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  void nextTopic() {
    if (currentIndex < topics.length - 1) {
      setState(() => currentIndex++);
    }
  }

  void previousTopic() {
    if (currentIndex > 0) {
      setState(() => currentIndex--);
    }
  }

  void startQuiz() {
    final questions = List<Map<String, String>>.from(topics);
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

    final others = topics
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

    final topic = topics[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather & Nature'),
        centerTitle: true,
        backgroundColor: const Color(0xFFD5F5E3),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8F8F0), Color(0xFFD5F5E3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const Text(
              'Explore Weather & Nature!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF287A55),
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
                        topic['emoji']!,
                        style: const TextStyle(fontSize: 105),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        topic['name']!,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF287A55),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        topic['urdu']!,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(fontSize: 27),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        topic['fact']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 17),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () => speak(topic['name']!),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('Listen'),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${currentIndex + 1} / ${topics.length}',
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
                    onPressed: currentIndex == 0 ? null : previousTopic,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex == topics.length - 1
                        ? null
                        : nextTopic,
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
                label: const Text('Start Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF287A55),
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
                  child: const Text('Back to Learning'),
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
        title: const Text('Weather & Nature Quiz'),
        backgroundColor: const Color(0xFFD5F5E3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: backToLearning,
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        color: const Color(0xFFE8F8F0),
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
              'What is this called?',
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
                    backgroundColor: const Color(0xFF287A55),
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
