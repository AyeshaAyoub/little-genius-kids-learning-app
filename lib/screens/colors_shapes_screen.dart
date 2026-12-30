import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ColorsShapesScreen extends StatefulWidget {
  const ColorsShapesScreen({super.key});

  @override
  State<ColorsShapesScreen> createState() => _ColorsShapesScreenState();
}

class _ColorsShapesScreenState extends State<ColorsShapesScreen> {
  final FlutterTts flutterTts = FlutterTts();

  String selectedCategory = 'Colors';
  int currentIndex = 0;

  final List<Map<String, dynamic>> colors = [
    {
      'name': 'Red',
      'urdu': 'لال',
      'fact': 'Tomatoes are red.',
      'color': Colors.red,
    },
    {
      'name': 'Blue',
      'urdu': 'نیلا',
      'fact': 'The sky looks blue.',
      'color': Colors.blue,
    },
    {
      'name': 'Yellow',
      'urdu': 'پیلا',
      'fact': 'The sun looks yellow.',
      'color': Colors.yellow,
    },
    {
      'name': 'Green',
      'urdu': 'سبز',
      'fact': 'Leaves are green.',
      'color': Colors.green,
    },
    {
      'name': 'Orange',
      'urdu': 'نارنجی',
      'fact': 'An orange fruit is orange.',
      'color': Colors.orange,
    },
    {
      'name': 'Purple',
      'urdu': 'جامنی',
      'fact': 'Grapes can be purple.',
      'color': Colors.purple,
    },
    {
      'name': 'Pink',
      'urdu': 'گلابی',
      'fact': 'Some flowers are pink.',
      'color': Colors.pink,
    },
    {
      'name': 'Black',
      'urdu': 'کالا',
      'fact': 'Coal is black.',
      'color': Colors.black,
    },
    {
      'name': 'White',
      'urdu': 'سفید',
      'fact': 'Milk is white.',
      'color': Colors.white,
    },
    {
      'name': 'Brown',
      'urdu': 'بھورا',
      'fact': 'Chocolate is brown.',
      'color': Colors.brown,
    },
  ];

  final List<Map<String, String>> shapes = [
    {
      'name': 'Circle',
      'urdu': 'دائرہ',
      'emoji': '⚪',
      'fact': 'A circle is round.',
    },
    {
      'name': 'Square',
      'urdu': 'مربع',
      'emoji': '🟦',
      'fact': 'A square has four equal sides.',
    },
    {
      'name': 'Triangle',
      'urdu': 'مثلث',
      'emoji': '🔺',
      'fact': 'A triangle has three sides.',
    },
    {
      'name': 'Rectangle',
      'urdu': 'مستطیل',
      'emoji': '▭',
      'fact': 'A rectangle has four sides.',
    },
    {
      'name': 'Star',
      'urdu': 'ستارہ',
      'emoji': '⭐',
      'fact': 'A star has five points.',
    },
    {
      'name': 'Heart',
      'urdu': 'دل',
      'emoji': '❤️',
      'fact': 'A heart is a lovely shape.',
    },
    {
      'name': 'Oval',
      'urdu': 'بیضوی',
      'emoji': '🥚',
      'fact': 'An oval is like a stretched circle.',
    },
    {
      'name': 'Diamond',
      'urdu': 'ہیرا نما',
      'emoji': '💎',
      'fact': 'A diamond shape has four sides.',
    },
  ];

  List<Map<String, dynamic>> get currentItems =>
      selectedCategory == 'Colors' ? colors : shapes;

  Map<String, dynamic> get currentItem => currentItems[currentIndex];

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

  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
      currentIndex = 0;
    });
  }

  void nextItem() {
    setState(() {
      if (currentIndex < currentItems.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
    });
  }

  void previousItem() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        currentIndex = currentItems.length - 1;
      }
    });
  }

  void startQuiz() {
    final List<Map<String, dynamic>> questions = [];

    final allItems = [
      ...colors.map(
        (e) => {
          'name': e['name'],
          'urdu': e['urdu'],
          'emoji': '●',
          'color': e['color'],
        },
      ),
      ...shapes.map(
        (e) => {
          'name': e['name'],
          'urdu': e['urdu'],
          'emoji': e['emoji'],
          'color': null,
        },
      ),
    ]..shuffle();

    for (int i = 0; i < 5; i++) {
      final correct = allItems[i];
      final options =
          allItems.where((e) => e['name'] != correct['name']).toList()
            ..shuffle();

      questions.add({
        'question': correct,
        'options': [
          correct['name'],
          ...options.take(3).map((e) => e['name'] as String),
        ]..shuffle(),
      });
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ColorShapeQuizScreen(questions: questions, speak: speak),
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
    final item = currentItem;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Colors & Shapes'),
        backgroundColor: Colors.purple.shade100,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: categoryButton('Colors', Colors.orange)),
                const SizedBox(width: 12),
                Expanded(child: categoryButton('Shapes', Colors.purple)),
              ],
            ),
            const SizedBox(height: 25),
            Text(
              '${currentIndex + 1} / ${currentItems.length}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            if (selectedCategory == 'Colors')
              Container(
                height: 190,
                width: 190,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: item['color'] as Color,
                  border: Border.all(color: Colors.black26, width: 2),
                ),
              )
            else
              Text(item['emoji'], style: const TextStyle(fontSize: 125)),
            const SizedBox(height: 25),
            Text(
              item['name'],
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item['urdu'],
              style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              item['fact'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => speak(item['name']),
              icon: const Icon(Icons.volume_up),
              label: const Text('Listen'),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: previousItem,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: nextItem,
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

  Widget categoryButton(String title, Color color) {
    final selected = selectedCategory == title;

    return ElevatedButton(
      onPressed: () => changeCategory(title),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? color : Colors.grey.shade300,
        foregroundColor: selected ? Colors.white : Colors.black,
        padding: const EdgeInsets.all(14),
      ),
      child: Text(title),
    );
  }
}

class ColorShapeQuizScreen extends StatefulWidget {
  final List<Map<String, dynamic>> questions;
  final Future<void> Function(String) speak;

  const ColorShapeQuizScreen({
    super.key,
    required this.questions,
    required this.speak,
  });

  @override
  State<ColorShapeQuizScreen> createState() => _ColorShapeQuizScreenState();
}

class _ColorShapeQuizScreenState extends State<ColorShapeQuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  String? selectedAnswer;
  bool answered = false;

  void checkAnswer(String answer) {
    if (answered) return;

    final correct = widget.questions[currentQuestion]['question']['name'];

    setState(() {
      selectedAnswer = answer;
      answered = true;
      if (answer == correct) score++;
    });
  }

  void nextQuestion() {
    if (currentQuestion < widget.questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(score: score, onSpeak: widget.speak),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.questions[currentQuestion];
    final question = data['question'] as Map<String, dynamic>;
    final options = data['options'] as List<String>;

    return Scaffold(
      appBar: AppBar(title: const Text('Colors & Shapes Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Question ${currentQuestion + 1} of 5',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Text(question['emoji'], style: const TextStyle(fontSize: 100)),
            const SizedBox(height: 15),
            if (question['color'] != null)
              Text('Which color is this?', style: const TextStyle(fontSize: 22))
            else
              const Text('What is this shape?', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 25),
            ...options.map(
              (option) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => checkAnswer(option),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !answered
                        ? Colors.deepPurple.shade100
                        : option == question['name']
                        ? Colors.green.shade300
                        : option == selectedAnswer
                        ? Colors.red.shade300
                        : Colors.grey.shade200,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              ),
            ),
            const Spacer(),
            if (answered)
              Text(
                selectedAnswer == question['name']
                    ? 'Excellent! Great work!'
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
                  currentQuestion == 4 ? 'See Result' : 'Next Question',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class QuizResultScreen extends StatelessWidget {
  final int score;
  final Future<void> Function(String) onSpeak;

  const QuizResultScreen({
    super.key,
    required this.score,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 90)),
            const Text(
              'Quiz Completed!',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              'Your Score: $score / 5',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 12),
            Text(
              score >= 4
                  ? 'Amazing work! 🌟'
                  : score >= 2
                  ? 'Good effort! Keep learning! 😊'
                  : 'Keep practicing! You can do it! 💪',
              style: const TextStyle(fontSize: 19),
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
