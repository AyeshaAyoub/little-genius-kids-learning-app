import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key});

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen> {
  final FlutterTts flutterTts = FlutterTts();

  bool isUrdu = false;
  int currentIndex = 0;

  final List<Map<String, String>> englishStories = [
    {
      'title': 'The Helpful Rabbit',
      'story': 'Once upon a time, a little rabbit saw a thirsty bird. He brought some water in a leaf. The bird drank the water and thanked the rabbit. They became good friends.',
      'moral': 'Always help others.',
    },
    {
      'title': 'The Honest Boy',
      'story': 'Ali found a wallet on his way to school. It had some money inside. He gave it to his teacher. The teacher found its owner and praised Ali for his honesty.',
      'moral': 'Honesty is the best policy.',
    },
    {
      'title': 'The Little Seed',
      'story': 'A little seed was planted in the ground. The rain gave it water and the sun gave it light. Slowly, it grew into a beautiful flower.',
      'moral': 'Good things take time to grow.',
    },
    {
      'title': 'The Clever Ant',
      'story': 'An ant found a big piece of bread. It was too heavy to carry alone. She called her friends. Together, they carried the bread to their home.',
      'moral': 'Teamwork makes us stronger.',
    },
    {
      'title': 'The Kind Elephant',
      'story': 'A little elephant saw a monkey stuck in a muddy place. The elephant used his long trunk to help the monkey. The monkey thanked him happily.',
      'moral': 'Kindness makes the world better.',
    },
  ];

  final List<Map<String, String>> urduStories = [
    {
      'title': 'مددگار خرگوش',
      'story': 'ایک دن ایک چھوٹے خرگوش نے ایک پیاسی چڑیا دیکھی۔ اس نے ایک پتے میں پانی لا کر چڑیا کو دیا۔ چڑیا نے پانی پیا اور خرگوش کا شکریہ ادا کیا۔ دونوں دوست بن گئے۔',
      'moral': 'ہمیشہ دوسروں کی مدد کریں۔',
    },
    {
      'title': 'ایماندار لڑکا',
      'story': 'علی کو اسکول جاتے ہوئے ایک بٹوا ملا۔ اس میں پیسے تھے۔ علی نے وہ بٹوا اپنے استاد کو دے دیا۔ استاد نے مالک کو بٹوا واپس کر دیا اور علی کی ایمانداری کی تعریف کی۔',
      'moral': 'ایمانداری بہترین خوبی ہے۔',
    },
    {
      'title': 'ننھا بیج',
      'story': 'ایک ننھا بیج زمین میں بویا گیا۔ بارش نے اسے پانی دیا اور سورج نے روشنی دی۔ آہستہ آہستہ وہ ایک خوبصورت پھول بن گیا۔',
      'moral': 'اچھی چیزوں کو وقت لگتا ہے۔',
    },
    {
      'title': 'عقلمند چیونٹی',
      'story': 'ایک چیونٹی کو روٹی کا بڑا ٹکڑا ملا۔ وہ اسے اکیلے نہیں اٹھا سکتی تھی۔ اس نے اپنی دوست چیونٹیوں کو بلایا۔ سب نے مل کر روٹی گھر پہنچا دی۔',
      'moral': 'مل جل کر کام کرنے سے کامیابی ملتی ہے۔',
    },
    {
      'title': 'مہربان ہاتھی',
      'story': 'ایک چھوٹے ہاتھی نے بندر کو کیچڑ میں پھنسا دیکھا۔ ہاتھی نے اپنی سونڈ سے بندر کو باہر نکالا۔ بندر نے خوش ہو کر اس کا شکریہ ادا کیا۔',
      'moral': 'مہربانی دنیا کو خوبصورت بناتی ہے۔',
    },
  ];

  List<Map<String, String>> get stories =>
      isUrdu ? urduStories : englishStories;

  Map<String, String> get currentStory => stories[currentIndex];

  @override
  void initState() {
    super.initState();
    setupTts();
  }

  Future<void> setupTts() async {
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(1.0);
    await flutterTts.setVolume(1.0);
  }

  Future<void> listenStory() async {
    await flutterTts.stop();

    if (isUrdu) {
      try {
        await flutterTts.setLanguage('ur-PK');
      } catch (e) {
        await flutterTts.setLanguage('ur-IN');
      }
    } else {
      await flutterTts.setLanguage('en-US');
    }

    await flutterTts.speak(
      '${currentStory['title']}. ${currentStory['story']}. ${currentStory['moral']}',
    );
  }

  void changeStory(int direction) {
    flutterTts.stop();

    setState(() {
      currentIndex =
          (currentIndex + direction + stories.length) % stories.length;
    });
  }

  void changeLanguage(bool urdu) {
    flutterTts.stop();

    setState(() {
      isUrdu = urdu;
      currentIndex = 0;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      appBar: AppBar(
        title: const Text(
          'Stories & Tales 📖',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFDCCBFF),
        foregroundColor: const Color(0xFF49318F),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                '✨ Little Stories, Big Lessons! ✨',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49318F),
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: languageButton(
                      'English',
                      !isUrdu,
                      () => changeLanguage(false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: languageButton(
                      'اردو',
                      isUrdu,
                      () => changeLanguage(true),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFDDEB), Color(0xFFFFEBC2)],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withValues(alpha: 0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text('📚', style: TextStyle(fontSize: 55)),

                    const SizedBox(height: 15),

                    Text(
                      currentStory['title']!,
                      textAlign: TextAlign.center,
                      textDirection: isUrdu
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF49318F),
                      ),
                    ),

                    const SizedBox(height: 22),

                    Text(
                      currentStory['story']!,
                      textAlign: TextAlign.center,
                      textDirection: isUrdu
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.8,
                        color: Color(0xFF49318F),
                      ),
                    ),

                    const SizedBox(height: 25),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            '🌟 Moral of the Story',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7657D5),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            currentStory['moral']!,
                            textAlign: TextAlign.center,
                            textDirection: isUrdu
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              ElevatedButton.icon(
                onPressed: listenStory,
                icon: const Icon(Icons.volume_up),
                label: const Text('Listen to Story'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7657D5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Story ${currentIndex + 1} of ${stories.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7657D5),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => changeStory(-1),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => changeStory(1),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7657D5),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget languageButton(String title, bool selected, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? const Color(0xFF7657D5) : Colors.white,
        foregroundColor: selected ? Colors.white : const Color(0xFF49318F),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }
}
