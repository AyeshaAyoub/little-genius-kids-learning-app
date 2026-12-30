import 'dart:async';

import 'package:flutter/material.dart';

class MemoryMatchScreen extends StatefulWidget {
  const MemoryMatchScreen({super.key});

  @override
  State<MemoryMatchScreen> createState() => _MemoryMatchScreenState();
}

class _MemoryMatchScreenState extends State<MemoryMatchScreen> {
  final List<String> pictures = [
    '🐶',
    '🐱',
    '🍎',
    '🍌',
    '🐶',
    '🐱',
    '🍎',
    '🍌',
  ];

  late List<String> cards;
  List<int> selectedCards = [];
  List<int> matchedCards = [];

  int moves = 0;
  bool checking = false;

  @override
  void initState() {
    super.initState();
    startGame();
  }

  void startGame() {
    cards = List<String>.from(pictures)..shuffle();
    selectedCards = [];
    matchedCards = [];
    moves = 0;
    checking = false;
  }

  void selectCard(int index) {
    if (checking ||
        selectedCards.contains(index) ||
        matchedCards.contains(index)) {
      return;
    }

    setState(() {
      selectedCards.add(index);
    });

    if (selectedCards.length == 2) {
      moves++;

      if (cards[selectedCards[0]] == cards[selectedCards[1]]) {
        setState(() {
          matchedCards.addAll(selectedCards);
          selectedCards.clear();
        });
      } else {
        checking = true;

        Timer(const Duration(milliseconds: 900), () {
          if (!mounted) return;

          setState(() {
            selectedCards.clear();
            checking = false;
          });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool completed = matchedCards.length == cards.length;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        title: const Text('Memory Match 🧩'),
        backgroundColor: const Color(0xFFFFD166),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Find the Matching Pictures!',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF49318F),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            Text(
              'Moves: $moves',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: cards.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final bool isVisible =
                      selectedCards.contains(index) ||
                      matchedCards.contains(index);

                  return GestureDetector(
                    onTap: () => selectCard(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: matchedCards.contains(index)
                            ? const Color(0xFF9BE7C4)
                            : const Color(0xFFA0C4FF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text(
                          isVisible ? cards[index] : '❓',
                          style: const TextStyle(fontSize: 34),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            if (completed) ...[
              const Text(
                'Amazing! You matched all pictures! ⭐',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF49318F),
                ),
              ),
              const SizedBox(height: 12),
            ],

            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  startGame();
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Restart Game'),
            ),
          ],
        ),
      ),
    );
  }
}
