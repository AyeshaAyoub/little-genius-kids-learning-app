import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FamilyScreen extends StatefulWidget {
  const FamilyScreen({super.key});

  @override
  State<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends State<FamilyScreen> {
  final FlutterTts flutterTts = FlutterTts();

  int currentIndex = 0;
  bool quizStarted = false;
  bool quizFinished = false;
  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  String feedback = '';

  final Random random = Random();

  final List<Map<String, String>> familyMembers = [
    {
      'name': 'Father',
      'urdu': 'والد',
      'emoji': '👨',
      'fact': 'Father is an important member of a family.',
    },
    {
      'name': 'Mother',
      'urdu': 'والدہ',
      'emoji': '👩',
      'fact': 'Mother loves and cares for her children.',
    },
    {
      'name': 'Brother',
      'urdu': 'بھائی',
      'emoji': '👦',
      'fact': 'A brother can be your friend and playmate.',
    },
    {
      'name': 'Sister',
      'urdu': 'بہن',
      'emoji': '👧',
      'fact': 'A sister can be your loving friend.',
    },
    {
      'name': 'Grandfather',
      'urdu': 'دادا / نانا',
      'emoji': '👴',
      'fact': 'Grandfather shares stories and wisdom.',
    },
    {
      'name': 'Grandmother',
      'urdu': 'دادی / نانی',
      'emoji': '👵',
      'fact': 'Grandmother gives love and care.',
    },
    {
      'name': 'Uncle',
      'urdu': 'چچا / ماموں',
      'emoji': '👨‍🦱',
      'fact': 'An uncle is the brother of your parent.',
    },
    {
      'name': 'Aunt',
      'urdu': 'پھوپھی / خالہ',
      'emoji': '👩‍🦱',
      'fact': 'An aunt is the sister of your parent.',
    },
    {
      'name': 'Son',
      'urdu': 'بیٹا',
      'emoji': '🧒',
      'fact': 'A son is a male child in a family.',
    },
    {
      'name': 'Daughter',
      'urdu': 'بیٹی',
      'emoji': '👧',
      'fact': 'A daughter is a female child in a family.',
    },
  ];

  List<Map<String, String>> quizQuestions = [];

  Future<void> speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.speak(text);
  }

  void nextMember() {
    if (currentIndex < familyMembers.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void previousMember() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  void startQuiz() {
    final questions = List<Map<String, String>>.from(familyMembers);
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
    final otherNames = familyMembers
        .where((member) => member['name'] != correct)
        .map((member) => member['name']!)
        .toList();

    otherNames.shuffle(random);

    final options = [correct, ...otherNames.take(3)];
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
        feedback = 'Great job! Correct answer!';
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
      setState(() {
        quizFinished = true;
      });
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
    if (quizStarted) {
      return buildQuizScreen();
    }

    final member = familyMembers[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Family'),
        backgroundColor: const Color(0xFFFFD6E7),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF1F6), Color(0xFFFFE0EC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const Text(
              'Meet My Family!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFFAD3970),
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
                        member['emoji']!,
                        style: const TextStyle(fontSize: 105),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        member['name']!,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFAD3970),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        member['urdu']!,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontSize: 27,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        member['fact']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () => speak(member['name']!),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('Listen'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFB6D0),
                          foregroundColor: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${currentIndex + 1} / ${familyMembers.length}',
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
                    onPressed: currentIndex == 0 ? null : previousMember,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: currentIndex == familyMembers.length - 1
                        ? null
                        : nextMember,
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
                label: const Text('Start Family Quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFAD3970),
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
        appBar: AppBar(
          title: const Text('Family Quiz Results'),
          backgroundColor: const Color(0xFFFFD6E7),
        ),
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
                    color: Color(0xFFAD3970),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  score >= 4
                      ? 'Excellent work! Keep it up!'
                      : 'Good effort! Keep practicing!',
                  style: const TextStyle(fontSize: 19),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: startQuiz,
                  child: const Text('Play Again'),
                ),
                ElevatedButton(
                  onPressed: backToLearning,
                  child: const Text('Back to Family'),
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
        title: const Text('Family Quiz'),
        backgroundColor: const Color(0xFFFFD6E7),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: backToLearning,
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        color: const Color(0xFFFFF1F6),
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
              'Who is this family member?',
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
                    backgroundColor: const Color(0xFFAD3970),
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
