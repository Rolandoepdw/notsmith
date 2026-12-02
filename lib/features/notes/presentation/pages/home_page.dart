import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/core/constants/app_colors.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';
import 'package:notsmith/shared/widgets/notsmith_logo.dart';
import 'package:notsmith/shared/widgets/note_card.dart';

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
        backgroundColor: const Color(0xFF232323),
        leadingWidth: 56,
        leading: const Padding(
          padding: EdgeInsets.only(left: 12),
          child: Center(child: NotsmithLogo(size: 32)),
        ),
        title: const Text(
          'Notsmith',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.forgeSilver,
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
            icon: const Icon(
              Icons.file_download_outlined,
              color: Color(0xFF9E9E9E),
            ),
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
                style: const TextStyle(color: Color(0xFFFFB59B)),
              ),
            );
          }

          if (state.notes.isEmpty) {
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
                            color: const Color(0xFF232323),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF2E2E2E)),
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
                    'Favorites',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF5F5F5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...state.favorites.map(
                    (l) => NoteCard(
                      id: l.id,
                      title: l.title,
                      progress: l.progress,
                      isCompleted: l.isCompleted,
                      isFavorite: true,
                      tags: l.tags,
                      keySuffix: 'favorite',
                      onDelete: () => _cubit.deleteNote(l.id),
                      onToggleFavorite: () => _cubit.toggleFavorite(l.id),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // All notes
                const Text(
                  'Recent notes',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 12),
                ...state.notes.map(
                  (l) => NoteCard(
                    id: l.id,
                    title: l.title,
                    progress: l.progress,
                    isCompleted: l.isCompleted,
                    isFavorite: l.isFavorite,
                    tags: l.tags,
                    keySuffix: 'all',
                    onDelete: () => _cubit.deleteNote(l.id),
                    onToggleFavorite: () => _cubit.toggleFavorite(l.id),
                  ),
                ),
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
          const NotsmithLogo(size: 104),
          const SizedBox(height: 16),
          const Text(
            'Forge your first lesson',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFFF5F5F5),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Import a .nsmith file or create a new one',
            style: TextStyle(fontSize: 14, color: Color(0xFF616161)),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go('/editor'),
            icon: const Icon(Icons.add),
            label: const Text('Create lesson'),
          ),
        ],
      ),
    );
  }
}
