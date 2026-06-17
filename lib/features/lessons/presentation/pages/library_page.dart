import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Library', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF9E9E9E)),
            onPressed: () => context.go('/search'),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Color(0xFF9E9E9E)),
            onPressed: () {},
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_library, size: 64, color: Color(0xFF252525)),
            SizedBox(height: 16),
            Text('Tu biblioteca', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
            SizedBox(height: 8),
            Text('Aquí aparecerán todas tus lecciones', style: TextStyle(color: Color(0xFF616161))),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }
}
