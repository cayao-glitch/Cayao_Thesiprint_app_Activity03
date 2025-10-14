// REQUIREMENT 4: TabBar with TabBarView
// REQUIREMENT 9: TabBar inside AppBar with three tabs
import 'package:flutter/material.dart';

class TabsDemoScreen extends StatelessWidget {
  const TabsDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        // REQUIREMENT 9: TabBar inside AppBar
        appBar: AppBar(
          title: const Text('TABS DEMO'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.chat), text: 'Chats'),
              Tab(icon: Icon(Icons.circle), text: 'Status'),
              Tab(icon: Icon(Icons.call), text: 'Calls'),
            ],
          ),
        ),
        // REQUIREMENT 4: TabBarView switches between screens
        body: TabBarView(
          children: [
            _buildTabContent(
              Icons.chat,
              'Chats',
              'This is the Chats tab. TabBar is inside the AppBar.',
              Colors.black,
            ),
            _buildTabContent(
              Icons.circle,
              'Status',
              'This is the Status tab. Swipe left or right to switch tabs.',
              const Color(0xFFD4AF37),
            ),
            _buildTabContent(
              Icons.call,
              'Calls',
              'This is the Calls tab. TabBarView manages the content.',
              const Color(0xFF808080),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(
      IconData icon, String title, String description, Color color) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF5F5DC),
            Color(0xFFFFFFFF),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: color),
              const SizedBox(height: 24),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF808080),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
