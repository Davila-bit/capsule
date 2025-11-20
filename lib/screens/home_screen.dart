import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/board_model.dart';
import '../services/auth_service.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authService = AuthService();

  final List<BoardModel> _boards = [
    BoardModel(
      id: 'personal',
      name: 'Personal Reflections',
      description: 'Messages to your future self',
      icon: Icons.psychology,
      color: CatppuccinMocha.mauve,
    ),
    BoardModel(
      id: 'goals',
      name: 'Future Goals',
      description: 'Dreams and aspirations',
      icon: Icons.flag,
      color: CatppuccinMocha.blue,
    ),
    BoardModel(
      id: 'gratitude',
      name: 'Gratitude Journal',
      description: 'Things you are grateful for',
      icon: Icons.favorite,
      color: CatppuccinMocha.pink,
    ),
    BoardModel(
      id: 'memories',
      name: 'Precious Memories',
      description: 'Moments worth remembering',
      icon: Icons.photo_album,
      color: CatppuccinMocha.peach,
    ),
    BoardModel(
      id: 'advice',
      name: 'Wisdom & Advice',
      description: 'Lessons learned along the way',
      icon: Icons.lightbulb,
      color: CatppuccinMocha.yellow,
    ),
    BoardModel(
      id: 'random',
      name: 'Random Thoughts',
      description: 'Whatever comes to mind',
      icon: Icons.bubble_chart,
      color: CatppuccinMocha.teal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CatppuccinMocha.base,
      appBar: AppBar(
        title: const Text('Time Capsule Boards'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: CatppuccinMocha.surface0,
                  title: const Text(
                    'About Time Capsule',
                    style: TextStyle(color: CatppuccinMocha.text),
                  ),
                  content: const Text(
                    'Send messages to your future self! All messages are locked for 1 year before you can read them.',
                    style: TextStyle(color: CatppuccinMocha.subtext1),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Got it!',
                        style: TextStyle(color: CatppuccinMocha.mauve),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Container(
          color: CatppuccinMocha.mantle,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: CatppuccinMocha.surface0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Icon(
                      Icons.lock_clock,
                      size: 48,
                      color: CatppuccinMocha.mauve,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Time Capsule',
                      style: TextStyle(
                        color: CatppuccinMocha.text,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _authService.currentUser?.email ?? '',
                      style: const TextStyle(
                        color: CatppuccinMocha.subtext1,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard, color: CatppuccinMocha.mauve),
                title: const Text(
                  'Message Boards',
                  style: TextStyle(color: CatppuccinMocha.text),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.person, color: CatppuccinMocha.blue),
                title: const Text(
                  'Profile',
                  style: TextStyle(color: CatppuccinMocha.text),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: CatppuccinMocha.peach),
                title: const Text(
                  'Settings',
                  style: TextStyle(color: CatppuccinMocha.text),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _boards.length,
          itemBuilder: (context, index) {
            final board = _boards[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatScreen(board: board),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        CatppuccinMocha.surface0,
                        CatppuccinMocha.surface1,
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: board.color.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            board.icon,
                            size: 36,
                            color: board.color,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          board.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: CatppuccinMocha.text,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          board.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: CatppuccinMocha.subtext1,
                            fontSize: 11,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
