import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class UrduScreen extends StatefulWidget {
  const UrduScreen({super.key});

  @override
  State<UrduScreen> createState() => _UrduScreenState();
}

class _UrduScreenState extends State<UrduScreen> {
  final FlutterTts flutterTts = FlutterTts();

  final List<Map<String, String>> letters = [
    {'letter': 'ا', 'word': 'انار', 'emoji': '🍎'},
    {'letter': 'ب', 'word': 'بکری', 'emoji': '🐐'},
    {'letter': 'پ', 'word': 'پتنگ', 'emoji': '🪁'},
    {'letter': 'ت', 'word': 'تتلی', 'emoji': '🦋'},
    {'letter': 'ٹ', 'word': 'ٹماٹر', 'emoji': '🍅'},
    {'letter': 'ث', 'word': 'ثمر', 'emoji': '🍇'},
    {'letter': 'ج', 'word': 'جہاز', 'emoji': '✈️'},
    {'letter': 'چ', 'word': 'چاند', 'emoji': '🌙'},
    {'letter': 'ح', 'word': 'حلوہ', 'emoji': '🍮'},
    {'letter': 'خ', 'word': 'خرگوش', 'emoji': '🐇'},
    {'letter': 'د', 'word': 'درخت', 'emoji': '🌳'},
    {'letter': 'ڈ', 'word': 'ڈبہ', 'emoji': '📦'},
    {'letter': 'ذ', 'word': 'ذہانت', 'emoji': '💡'},
    {'letter': 'ر', 'word': 'رسی', 'emoji': '🪢'},
    {'letter': 'ڑ', 'word': 'پہاڑ', 'emoji': '⛰️'},
    {'letter': 'ز', 'word': 'زرافہ', 'emoji': '🦒'},
    {'letter': 'ژ', 'word': 'ژالہ باری', 'emoji': '🌨️'},
    {'letter': 'س', 'word': 'سیب', 'emoji': '🍎'},
    {'letter': 'ش', 'word': 'شیر', 'emoji': '🦁'},
    {'letter': 'ص', 'word': 'صابن', 'emoji': '🧼'},
    {'letter': 'ض', 'word': 'ضیافت', 'emoji': '🍽️'},
    {'letter': 'ط', 'word': 'طوطا', 'emoji': '🦜'},
    {'letter': 'ظ', 'word': 'ظرف', 'emoji': '🥣'},
    {'letter': 'ع', 'word': 'عینک', 'emoji': '👓'},
    {'letter': 'غ', 'word': 'غبارہ', 'emoji': '🎈'},
    {'letter': 'ف', 'word': 'فوارہ', 'emoji': '⛲'},
    {'letter': 'ق', 'word': 'قلم', 'emoji': '✏️'},
    {'letter': 'ک', 'word': 'کتاب', 'emoji': '📚'},
    {'letter': 'گ', 'word': 'گلاب', 'emoji': '🌹'},
    {'letter': 'ل', 'word': 'لیموں', 'emoji': '🍋'},
    {'letter': 'م', 'word': 'مچھلی', 'emoji': '🐟'},
    {'letter': 'ن', 'word': 'ناک', 'emoji': '👃'},
    {'letter': 'و', 'word': 'وردی', 'emoji': '👕'},
    {'letter': 'ہ', 'word': 'ہاتھی', 'emoji': '🐘'},
    {'letter': 'ھ', 'word': 'بھالو', 'emoji': '🐻'},
    {'letter': 'ء', 'word': 'مسئلہ', 'emoji': '📖'},
    {'letter': 'ی', 'word': 'یاد', 'emoji': '💭'},
    {'letter': 'ے', 'word': 'کیلے', 'emoji': '🍌'},
  ];

  @override
  void initState() {
    super.initState();
    setupVoice();
  }

  Future<void> setupVoice() async {
    try {
      await flutterTts.setLanguage('ur-PK');
    } catch (e) {
      try {
        await flutterTts.setLanguage('ur-IN');
      } catch (e) {
        debugPrint('Urdu voice is not available on this device.');
      }
    }

    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.0);
    await flutterTts.setVolume(1.0);
  }

  Future<void> speakLetter(Map<String, String> item) async {
    await flutterTts.stop();

    await flutterTts.speak('${item['letter']}. ${item['word']}');
  }

  void showLetter(Map<String, String> item) {
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item['letter']!,
                  style: const TextStyle(
                    fontSize: 85,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF49318F),
                  ),
                ),

                Text(item['emoji']!, style: const TextStyle(fontSize: 65)),

                const SizedBox(height: 10),

                Text(
                  '${item['letter']} سے ${item['word']}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF49318F),
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: () => speakLetter(item),
                  icon: const Icon(Icons.volume_up),
                  label: const Text(
                    'آواز سنیں',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7657D5),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('بند کریں'),
              ),
            ],
          ),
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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8E7),

        appBar: AppBar(
          title: const Text(
            'اردو سیکھیں',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF9BE7C4),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              const Text(
                'آئیں اردو سیکھیں! 🌸',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49318F),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'کسی بھی حرف پر کلک کریں اور سیکھیں!',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.builder(
                  itemCount: letters.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),

                  itemBuilder: (context, index) {
                    final item = letters[index];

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

                        child: Center(
                          child: Text(
                            item['letter']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF49318F),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
