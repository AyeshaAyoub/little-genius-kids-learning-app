import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PoemsScreen extends StatefulWidget {
  const PoemsScreen({super.key});

  @override
  State<PoemsScreen> createState() => _PoemsScreenState();
}

class _PoemsScreenState extends State<PoemsScreen> {
  final FlutterTts flutterTts = FlutterTts();

  bool isEnglish = true;
  int currentIndex = 0;

  final List<Map<String, String>> englishPoems = [
    {
      'title': 'My Little Star',
      'poem':
          'Twinkle, twinkle, little star,\n'
          'Shining brightly from afar.\n'
          'In the sky so big and blue,\n'
          'I see a little light from you.\n'
          'Goodnight star, shine all night,\n'
          'Fill my dreams with lovely light!',
    },
    {
      'title': 'The Happy Sun',
      'poem':
          'Good morning, happy sun,\n'
          'A brand-new day has just begun.\n'
          'You bring us warmth, you bring us light,\n'
          'You make the whole world look so bright.\n'
          'We smile and play under your glow,\n'
          'Dear sunny friend, we love you so!',
    },
    {
      'title': 'My Little Garden',
      'poem':
          'Flowers dancing in the breeze,\n'
          'Butterflies among the trees.\n'
          'Little bees go buzz, buzz, buzz,\n'
          'Making honey just for us.\n'
          'Water plants and watch them grow,\n'
          'A lovely garden starts to glow!',
    },
    {
      'title': 'Animal Friends',
      'poem':
          'Little rabbit hops around,\n'
          'Tiny birds make happy sounds.\n'
          'Big elephants walk so slow,\n'
          'Busy monkeys swing and go.\n'
          'Every animal is a friend,\n'
          'Love and care we always send!',
    },
    {
      'title': 'ABC Song',
      'poem':
          'A, B, C, come sing with me,\n'
          'D, E, F, as happy as can be.\n'
          'G, H, I, reach for the sky,\n'
          'J, K, L, wave hello and smile.\n'
          'M to Z, now we all know,\n'
          'Letters help our words to grow!',
    },
  ];

  final List<Map<String, String>> urduPoems = [
    {
      'title': 'میرا پیارا چاند',
      'poem':
          'چندا ماما پیارے ہیں،\n'
          'آسمان کے تارے ہیں۔\n'
          'رات کو جب آتے ہیں،\n'
          'سب کو خوب لبھاتے ہیں۔\n'
          'چم چم کرتے پیارے چاند،\n'
          'خوشیاں لاتے پیارے چاند۔',
    },
    {
      'title': 'صبح کا سورج',
      'poem':
          'صبح ہوئی سورج نکلا،\n'
          'سارا عالم روشن چمکا۔\n'
          'چڑیاں گائیں پیارے گیت،\n'
          'پھولوں پر ہے شبنم کی پریت۔\n'
          'اٹھو بچو کھیلنے جاؤ،\n'
          'ہنسو گاؤ خوشیاں پاؤ۔',
    },
    {
      'title': 'میرا باغ',
      'poem':
          'میرے باغ میں پھول کھلے،\n'
          'رنگ برنگے خوب سجے۔\n'
          'تتلی آئی اڑتی اڑتی،\n'
          'پھولوں پر وہ بیٹھی ہنستی۔\n'
          'پودوں کو ہم پانی دیں،\n'
          'باغ کو خوبصورت کر دیں۔',
    },
    {
      'title': 'ننھی چڑیا',
      'poem':
          'ننھی چڑیا اڑتی جائے،\n'
          'میٹھے میٹھے گیت سنائے۔\n'
          'صبح سویرے دانہ چگتی،\n'
          'شام کو اپنے گھر میں رہتی۔\n'
          'ہم سب اس سے پیار کریں،\n'
          'اس کی حفاظت بھی کریں۔',
    },
    {
      'title': 'اچھے بچے',
      'poem':
          'اچھے بچے سچ بولیں،\n'
          'سب سے پیار سے وہ بولیں۔\n'
          'بڑوں کی عزت کرتے ہیں،\n'
          'چھوٹوں سے پیار کرتے ہیں۔\n'
          'مل جل کر سب کھیلیں،\n'
          'خوشیوں کے پھول کھلائیں۔',
    },
  ];

  List<Map<String, String>> get currentPoems =>
      isEnglish ? englishPoems : urduPoems;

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

  Future<void> speakPoem() async {
    await flutterTts.stop();

    if (isEnglish) {
      await flutterTts.setLanguage('en-US');
    } else {
      try {
        await flutterTts.setLanguage('ur-PK');
      } catch (_) {
        await flutterTts.setLanguage('ur-IN');
      }
    }

    await flutterTts.speak(
      '${currentPoems[currentIndex]['title']}. '
      '${currentPoems[currentIndex]['poem']}',
    );
  }

  void changeLanguage(bool english) {
    flutterTts.stop();
    setState(() {
      isEnglish = english;
      currentIndex = 0;
    });
  }

  void nextPoem() {
    flutterTts.stop();
    setState(() {
      if (currentIndex < currentPoems.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
    });
  }

  void previousPoem() {
    flutterTts.stop();
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        currentIndex = currentPoems.length - 1;
      }
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final poem = currentPoems[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(
        title: const Text(
          'Poems & Rhymes',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF49318F),
          ),
        ),
        backgroundColor: const Color(0xFFDCCBFF),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDCCBFF), Color(0xFFFFDDEB)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  children: [
                    Text('🎵 📚 🌟', style: TextStyle(fontSize: 35)),
                    SizedBox(height: 8),
                    Text(
                      'Sing, Listen & Enjoy!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF49318F),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Beautiful poems for little learners',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xFF654A9E)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Choose Your Language',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49318F),
                ),
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: languageButton(
                      'English',
                      Icons.language,
                      isEnglish,
                      () => changeLanguage(true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: languageButton(
                      'اردو',
                      Icons.menu_book,
                      !isEnglish,
                      () => changeLanguage(false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                'Poem ${currentIndex + 1} of ${currentPoems.length}',
                style: const TextStyle(
                  color: Color(0xFF7657D5),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFDCCBFF), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text('✨ 🎶 ✨', style: TextStyle(fontSize: 30)),
                    const SizedBox(height: 12),
                    Text(
                      poem['title']!,
                      textAlign: TextAlign.center,
                      textDirection: isEnglish
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7657D5),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      poem['poem']!,
                      textAlign: TextAlign.center,
                      textDirection: isEnglish
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      style: TextStyle(
                        fontSize: isEnglish ? 19 : 22,
                        height: 1.9,
                        color: const Color(0xFF49318F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: speakPoem,
                        icon: const Icon(Icons.volume_up),
                        label: const Text(
                          'Listen to Poem',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7657D5),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: previousPoem,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF7657D5),
                        minimumSize: const Size(0, 50),
                        side: const BorderSide(color: Color(0xFF7657D5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: nextPoem,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF20C84B),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Text(
                '🌈 Keep singing and smiling! 🌟',
                style: TextStyle(
                  color: Color(0xFF7657D5),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget languageButton(
    String title,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? const Color(0xFF7657D5) : Colors.white,
        foregroundColor: selected ? Colors.white : const Color(0xFF7657D5),
        elevation: selected ? 3 : 0,
        minimumSize: const Size(0, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFFDCCBFF)),
        ),
      ),
    );
  }
}
