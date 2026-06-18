import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/lessons/presentation/cubit/library_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';
import 'package:notsmith/shared/widgets/lesson_card.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  late final LibraryCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<LibraryCubit>();
    _cubit.load();
  }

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
            onPressed: () => context.push('/search'),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Color(0xFF9E9E9E)),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocBuilder<LibraryCubit, LibraryState>(
        builder: (context, state) {
          if (state.status == LibraryStatus.loading) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A)));
          }
          if (state.status == LibraryStatus.error) {
            return Center(child: Text('Error: ${state.error}', style: const TextStyle(color: Color(0xFFFFB4AB))));
          }
          if (state.lessons.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_library, size: 64, color: Color(0xFF252525)),
                  SizedBox(height: 16),
                  Text('Tu biblioteca', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
                  SizedBox(height: 8),
                  Text('Aquí aparecerán todas tus notas', style: TextStyle(color: Color(0xFF616161))),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.lessons.length,
            itemBuilder: (context, index) {
              final lesson = state.lessons[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LessonCard(
                  id: lesson.id,
                  title: lesson.title,
                  progress: lesson.progress,
                  isCompleted: lesson.isCompleted,
                  isFavorite: lesson.isFavorite,
                  tags: lesson.tags,
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }
}
