import 'package:flutter/material.dart';

import 'animals_screen.dart';
import 'birds_screen.dart';
import 'fruits_screen.dart';
import 'vegetables_screen.dart';
import 'colors_shapes_screen.dart';
import 'body_parts_screen.dart';
import 'family_screen.dart';
import 'transport_screen.dart';
import 'weather_nature_screen.dart';

class GeneralKnowledgeScreen extends StatelessWidget {
  const GeneralKnowledgeScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'name': 'Animals', 'emoji': '🐘', 'color': Color(0xFFFFE0B2)},
    {'name': 'Birds', 'emoji': '🦜', 'color': Color(0xFFD1F2EB)},
    {'name': 'Fruits', 'emoji': '🍎', 'color': Color(0xFFFFD6D6)},
    {'name': 'Vegetables', 'emoji': '🥕', 'color': Color(0xFFE2F0CB)},
    {'name': 'Colors & Shapes', 'emoji': '🎨', 'color': Color(0xFFE6D6FF)},
    {'name': 'Body Parts', 'emoji': '👀', 'color': Color(0xFFFFE5B4)},
    {'name': 'Family', 'emoji': '👨‍👩‍👧‍👦', 'color': Color(0xFFFFD6E7)},
    {'name': 'Transport', 'emoji': '🚗', 'color': Color(0xFFD6EAF8)},
    {'name': 'Weather & Nature', 'emoji': '🌈', 'color': Color(0xFFD5F5E3)},
  ];

  void openCategory(BuildContext context, String name) {
    Widget? screen;

    switch (name) {
      case 'Animals':
        screen = const AnimalsScreen();
        break;
      case 'Birds':
        screen = const BirdsScreen();
        break;
      case 'Fruits':
        screen = const FruitsScreen();
        break;
      case 'Vegetables':
        screen = const VegetablesScreen();
        break;
      case 'Colors & Shapes':
        screen = const ColorsShapesScreen();
        break;
      case 'Body Parts':
        screen = const BodyPartsScreen();
        break;
      case 'Family':
        screen = const FamilyScreen();
        break;
      case 'Transport':
        screen = const TransportScreen();
        break;
      case 'Weather & Nature':
        screen = const WeatherNatureScreen();
        break;
    }

    if (screen != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => screen!));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('$name coming soon!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('General Knowledge'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFE0B2),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => openCategory(context, category['name'] as String),
              child: Container(
                decoration: BoxDecoration(
                  color: category['color'] as Color,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      category['emoji'] as String,
                      style: const TextStyle(fontSize: 55),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      category['name'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
