import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_state.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';
import 'package:notsmith/shared/widgets/lesson_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<HomeCubit>();
    _cubit.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          '🔨 Notsmith',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFFE8754A),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF9E9E9E)),
            onPressed: () => context.push('/search'),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Color(0xFFE8754A)),
            onPressed: () => context.go('/editor'),
          ),
          IconButton(
            icon: const Icon(Icons.file_download_outlined, color: Color(0xFF9E9E9E)),
            onPressed: () {
              // TODO: Import .nsmith file
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == HomeStatus.error) {
            return Center(
              child: Text(
                'Error: ${state.error}',
                style: const TextStyle(color: Color(0xFFFFB4AB)),
              ),
            );
          }

          if (state.lessons.isEmpty) {
            return _buildEmptyState(context);
          }

          return RefreshIndicator(
            onRefresh: _cubit.load,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Collections section
                if (state.collections.isNotEmpty) ...[
                  const Text(
                    'Collections',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF5F5F5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.collections.length,
                      itemBuilder: (context, index) {
                        final col = state.collections[index];
                        return Container(
                          width: 120,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF252525)),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => context.go('/collection/${col.id}'),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      col.icon ?? '📁',
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      col.name,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFFF5F5F5),
                                      ),
                                      maxLines: 1,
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
                  const SizedBox(height: 24),
                ],

                // Favorites section
                if (state.favorites.isNotEmpty) ...[
                  const Text(
                    '⭐ Favorites',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF5F5F5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...state.favorites.map((l) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: LessonCard(
                      id: l.id,
                      title: l.title,
                      progress: l.progress,
                      isCompleted: l.isCompleted,
                      isFavorite: true,
                      tags: l.tags,
                    ),
                  )),
                  const SizedBox(height: 24),
                ],

                // All lessons
                const Text(
                  'Recent Notes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 12),
                ...state.lessons.map((l) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: LessonCard(
                    id: l.id,
                    title: l.title,
                    progress: l.progress,
                    isCompleted: l.isCompleted,
                    isFavorite: l.isFavorite,
                    tags: l.tags,
                  ),
                )),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/editor'),
        backgroundColor: const Color(0xFFE8754A),
        child: const Icon(Icons.add, color: Color(0xFF0D0D0D)),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.engineering,
            size: 64,
            color: Color(0xFF252525),
          ),
          const SizedBox(height: 16),
          const Text(
            'Forja tu primera lección',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFFF5F5F5),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Importa un archivo .nsmith o crea una nueva',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF616161),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go('/editor'),
            icon: const Icon(Icons.add),
            label: const Text('Crear lección'),
          ),
        ],
      ),
    );
  }
}
