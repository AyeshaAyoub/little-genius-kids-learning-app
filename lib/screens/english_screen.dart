import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class EnglishScreen extends StatefulWidget {
  const EnglishScreen({super.key});

  @override
  State<EnglishScreen> createState() => _EnglishScreenState();
}

class _EnglishScreenState extends State<EnglishScreen> {
  final FlutterTts flutterTts = FlutterTts();

  final List<Map<String, String>> alphabet = [
    {'capital': 'A', 'small': 'a', 'emoji': '🍎', 'word': 'Apple'},
    {'capital': 'B', 'small': 'b', 'emoji': '⚽', 'word': 'Ball'},
    {'capital': 'C', 'small': 'c', 'emoji': '🐱', 'word': 'Cat'},
    {'capital': 'D', 'small': 'd', 'emoji': '🐶', 'word': 'Dog'},
    {'capital': 'E', 'small': 'e', 'emoji': '🐘', 'word': 'Elephant'},
    {'capital': 'F', 'small': 'f', 'emoji': '🐟', 'word': 'Fish'},
    {'capital': 'G', 'small': 'g', 'emoji': '🍇', 'word': 'Grapes'},
    {'capital': 'H', 'small': 'h', 'emoji': '🏠', 'word': 'House'},
    {'capital': 'I', 'small': 'i', 'emoji': '🍦', 'word': 'Ice Cream'},
    {'capital': 'J', 'small': 'j', 'emoji': '🧃', 'word': 'Juice'},
    {'capital': 'K', 'small': 'k', 'emoji': '🪁', 'word': 'Kite'},
    {'capital': 'L', 'small': 'l', 'emoji': '🦁', 'word': 'Lion'},
    {'capital': 'M', 'small': 'm', 'emoji': '🥭', 'word': 'Mango'},
    {'capital': 'N', 'small': 'n', 'emoji': '🪺', 'word': 'Nest'},
    {'capital': 'O', 'small': 'o', 'emoji': '🍊', 'word': 'Orange'},
    {'capital': 'P', 'small': 'p', 'emoji': '🦜', 'word': 'Parrot'},
    {'capital': 'Q', 'small': 'q', 'emoji': '👑', 'word': 'Queen'},
    {'capital': 'R', 'small': 'r', 'emoji': '🐰', 'word': 'Rabbit'},
    {'capital': 'S', 'small': 's', 'emoji': '☀️', 'word': 'Sun'},
    {'capital': 'T', 'small': 't', 'emoji': '🐯', 'word': 'Tiger'},
    {'capital': 'U', 'small': 'u', 'emoji': '☂️', 'word': 'Umbrella'},
    {'capital': 'V', 'small': 'v', 'emoji': '🚐', 'word': 'Van'},
    {'capital': 'W', 'small': 'w', 'emoji': '⌚', 'word': 'Watch'},
    {'capital': 'X', 'small': 'x', 'emoji': '🎼', 'word': 'Xylophone'},
    {'capital': 'Y', 'small': 'y', 'emoji': '🪀', 'word': 'Yo-Yo'},
    {'capital': 'Z', 'small': 'z', 'emoji': '🦓', 'word': 'Zebra'},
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

  Future<void> speakLetter(Map<String, String> item) async {
    await flutterTts.stop();

    final capital = item['capital']!;
    final small = item['small']!;
    final word = item['word']!;

    await flutterTts.speak('$capital. Small $small. $capital is for $word.');
  }

  void showLetter(Map<String, String> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Capital and Small Letter',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item['capital']!,
                    style: const TextStyle(
                      fontSize: 65,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(width: 25),
                  Text(
                    item['small']!,
                    style: const TextStyle(
                      fontSize: 65,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(item['emoji']!, style: const TextStyle(fontSize: 65)),

              const SizedBox(height: 10),

              Text(
                '${item['capital']} is for ${item['word']}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () => speakLetter(item),
                icon: const Icon(Icons.volume_up),
                label: const Text('Listen'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );

    speakLetter(item);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Alphabet'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Text(
              'Learn Capital and Small Letters!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.builder(
                itemCount: alphabet.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final item = alphabet[index];

                  return GestureDetector(
                    onTap: () => showLetter(item),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors
                            .primaries[index % Colors.primaries.length]
                            .shade100,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.deepPurple.shade100),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item['capital']!,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                          Text(
                            item['small']!,
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: Colors.pink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
