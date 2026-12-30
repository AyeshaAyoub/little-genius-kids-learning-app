import 'package:flutter/material.dart';

import 'memory_match_screen.dart';
import 'find_letter_screen.dart';
import 'count_objects_screen.dart';
import 'word_building_screen.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  final List<Map<String, dynamic>> games = const [
    {'title': 'Memory Match', 'emoji': '🧠', 'color': Color(0xFFFFD6A5)},
    {'title': 'Find the Letter', 'emoji': '🔤', 'color': Color(0xFFCAFFBF)},
    {'title': 'Count Objects', 'emoji': '🔢', 'color': Color(0xFFA0C4FF)},
    {'title': 'Word Building', 'emoji': '🧩', 'color': Color(0xFFCDB4DB)},
  ];

  void openGame(BuildContext context, int index) {
    Widget screen;

    switch (index) {
      case 0:
        screen = const MemoryMatchScreen();
        break;

      case 1:
        screen = const FindLetterScreen();
        break;

      case 2:
        screen = const CountObjectsScreen();
        break;

      case 3:
        screen = const WordBuildingScreen();
        break;

      default:
        return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Fun Learning Games 🎮'),
        backgroundColor: const Color(0xFFFFD6A5),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: GridView.builder(
          itemCount: games.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, index) {
            final game = games[index];

            return GestureDetector(
              onTap: () => openGame(context, index),
              child: Container(
                decoration: BoxDecoration(
                  color: game['color'],
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(game['emoji'], style: const TextStyle(fontSize: 55)),
                    const SizedBox(height: 12),
                    Text(
                      game['title'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF49318F),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Tap to Play ▶', style: TextStyle(fontSize: 13)),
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
