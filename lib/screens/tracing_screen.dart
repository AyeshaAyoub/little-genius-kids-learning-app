import 'package:flutter/material.dart';

class TracingScreen extends StatefulWidget {
  const TracingScreen({super.key});

  @override
  State<TracingScreen> createState() => _TracingScreenState();
}

class _TracingScreenState extends State<TracingScreen> {
  String selectedCategory = 'English';
  String selectedItem = 'A';

  final List<Offset?> points = [];

  final Map<String, List<String>> categories = {
    'English': 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split(''),
    'Urdu': [
      'ا',
      'ب',
      'پ',
      'ت',
      'ٹ',
      'ث',
      'ج',
      'چ',
      'ح',
      'خ',
      'د',
      'ڈ',
      'ذ',
      'ر',
      'ڑ',
      'ز',
      'ژ',
      'س',
      'ش',
      'ص',
      'ض',
      'ط',
      'ظ',
      'ع',
      'غ',
      'ف',
      'ق',
      'ک',
      'گ',
      'ل',
      'م',
      'ن',
      'و',
      'ہ',
      'ھ',
      'ء',
      'ی',
      'ے',
    ],
    'Numbers': List.generate(10, (index) => '$index'),
    'Shapes': ['○', '□', '△', '☆', '♡'],
  };

  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
      selectedItem = categories[category]!.first;
      points.clear();
    });
  }

  void clearDrawing() {
    setState(() {
      points.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = categories[selectedCategory]!;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text(
          'Finger Tracing Studio ✏️',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFB9A7F5),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),

          const Text(
            'Let’s Learn by Tracing!',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF49318F),
            ),
          ),

          const SizedBox(height: 15),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: categories.keys.map((category) {
              return ChoiceChip(
                label: Text(category),
                selected: selectedCategory == category,
                onSelected: (_) => changeCategory(category),
              );
            }).toList(),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: items.map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(item, style: const TextStyle(fontSize: 20)),
                    selected: selectedItem == item,
                    onSelected: (_) {
                      setState(() {
                        selectedItem = item;
                        points.clear();
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Trace with your finger below 👇',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: const Color(0xFFB9A7F5), width: 3),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: GestureDetector(
                    onPanStart: (details) {
                      setState(() {
                        points.add(details.localPosition);
                      });
                    },
                    onPanUpdate: (details) {
                      setState(() {
                        points.add(details.localPosition);
                      });
                    },
                    onPanEnd: (_) {
                      setState(() {
                        points.add(null);
                      });
                    },
                    child: CustomPaint(
                      painter: TracingPainter(
                        points: points,
                        guide: selectedItem,
                        isUrdu: selectedCategory == 'Urdu',
                        isShape: selectedCategory == 'Shapes',
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 5, 16, 20),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: clearDrawing,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7657D5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TracingPainter extends CustomPainter {
  final List<Offset?> points;
  final String guide;
  final bool isUrdu;
  final bool isShape;

  TracingPainter({
    required this.points,
    required this.guide,
    required this.isUrdu,
    required this.isShape,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final guidePainter = TextPainter(
      text: TextSpan(
        text: guide,
        style: TextStyle(
          fontSize: 220,
          fontWeight: FontWeight.bold,
          color: Colors.purple.withValues(alpha: 0.16),
        ),
      ),
      textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
    );

    guidePainter.layout(maxWidth: size.width);

    guidePainter.paint(
      canvas,
      Offset(
        (size.width - guidePainter.width) / 2,
        (size.height - guidePainter.height) / 2,
      ),
    );

    final drawingPaint = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, drawingPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant TracingPainter oldDelegate) {
    return true;
  }
}
