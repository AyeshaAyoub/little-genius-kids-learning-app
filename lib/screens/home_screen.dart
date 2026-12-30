import 'package:flutter/material.dart';

import 'english_screen.dart';
import 'urdu_screen.dart';
import 'numbers_screen.dart';
import 'games_screen.dart';
import 'tracing_screen.dart';
import 'general_knowledge_screen.dart';
import 'poems_screen.dart';
import 'stories_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFDCCBFF),
                      Color(0xFFFFDDEB),
                      Color(0xFFFFEBC2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.10),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: Color(0xFF7657D5),
                          size: 27,
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.star, color: Colors.orange, size: 25),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your magical learning journey starts here! ⭐',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF49318F),
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '📚  Learn  •  Play  •  Grow',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF654A9E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Color(0xFF7657D5), size: 25),
                  SizedBox(width: 9),
                  Text(
                    'Explore Learning',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF49318F),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 17),

              LearningCard(
                title: 'English Alphabet',
                subtitle: 'Learn A to Z',
                icon: Icons.abc,
                color: const Color(0xFFFFD166),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EnglishScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'Urdu Learning',
                subtitle: 'Learn Urdu حروفِ تہجی',
                icon: Icons.menu_book,
                color: const Color(0xFF9BE7C4),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const UrduScreen()),
                  );
                },
              ),

              LearningCard(
                title: 'Numbers & Math',
                subtitle: 'Count and solve',
                icon: Icons.calculate,
                color: const Color(0xFFFFB4A2),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NumbersScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'Fun Games',
                subtitle: 'Play and discover',
                icon: Icons.sports_esports,
                color: const Color(0xFFA0C4FF),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GamesScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'Finger Tracing Studio',
                subtitle: 'Trace letters, numbers and shapes',
                icon: Icons.draw,
                color: const Color(0xFFD8B4FE),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TracingScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'General Knowledge',
                subtitle: 'Explore animals, fruits, birds and more',
                icon: Icons.public,
                color: const Color(0xFFFFCC80),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GeneralKnowledgeScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'Poems & Rhymes',
                subtitle: 'Enjoy English and Urdu poems',
                icon: Icons.music_note,
                color: const Color(0xFFFFD6E7),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PoemsScreen(),
                    ),
                  );
                },
              ),

              LearningCard(
                title: 'Stories & Tales',
                subtitle: 'Read and listen to lovely stories',
                icon: Icons.auto_stories,
                color: const Color(0xFFCDB4DB),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StoriesScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  '🌈 Keep learning and shining! 🌟',
                  style: TextStyle(
                    color: Color(0xFF7657D5),
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LearningCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const LearningCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: const Color(0xFF7657D5).withValues(alpha: 0.12),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: color.withValues(alpha: 0.35),
        highlightColor: color.withValues(alpha: 0.12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color,
                child: Icon(icon, size: 30, color: Colors.black87),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF49318F),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 17,
                color: Color(0xFF7657D5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
