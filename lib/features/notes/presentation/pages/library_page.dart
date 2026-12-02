import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/notes/presentation/cubit/library_cubit.dart';
import 'package:notsmith/features/notes/presentation/cubit/home_state.dart';
import 'package:notsmith/shared/widgets/bottom_nav_bar.dart';
import 'package:notsmith/shared/widgets/notsmith_logo.dart';
import 'package:notsmith/shared/widgets/note_card.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  late final LibraryCubit _cubit;
  String _selectedFilter = 'all'; // 'all', 'recent', 'favorites'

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
        backgroundColor: const Color(0xFF232323),
        title: const Text(
          'Library',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFFF5F5F5),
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
        ],
      ),
      body: BlocBuilder<LibraryCubit, LibraryState>(
        builder: (context, state) {
          if (state.status == LibraryStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE8754A)),
            );
          }
          if (state.status == LibraryStatus.error) {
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

          final favorites = state.notes.where((n) => n.isFavorite).toList();
          final recents = state.notes; // Notes in DB sorted by recent

          return RefreshIndicator(
            onRefresh: _cubit.load,
            color: const Color(0xFFE8754A),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Filter Chips (Clean styling, no emojis)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('all', 'All (${state.notes.length})'),
                      const SizedBox(width: 8),
                      _buildFilterChip('recent', 'Recent (${recents.length})'),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'favorites',
                        'Favorites (${favorites.length})',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Selected Filter Content
                if (_selectedFilter == 'favorites')
                  ..._buildVerticalNotesList(
                    context,
                    notes: favorites,
                    emptyMessage: 'No favorite notes yet',
                    emptySubmessage: 'Tap the star on any note to add it here.',
                  )
                else if (_selectedFilter == 'recent')
                  ..._buildVerticalNotesList(
                    context,
                    notes: recents,
                    emptyMessage: 'No recent notes',
                    emptySubmessage: 'Create your first note to see it here.',
                  )
                else ...[
                  // Default view: horizontal Recent section + vertical All Notes section
                  if (recents.isNotEmpty) ...[
                    const Text(
                      'Recent',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF5F5F5),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 122,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recents.length,
                        itemBuilder: (context, index) {
                          final note = recents[index];
                          return NoteCard(
                            id: note.id,
                            title: note.title,
                            progress: note.progress,
                            isCompleted: note.isCompleted,
                            isFavorite: note.isFavorite,
                            tags: note.tags,
                            isHorizontal: true,
                            onToggleFavorite: () =>
                                _cubit.toggleFavorite(note.id),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  const Text(
                    'All notes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF5F5F5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...state.notes.map(
                    (note) => NoteCard(
                      id: note.id,
                      title: note.title,
                      progress: note.progress,
                      isCompleted: note.isCompleted,
                      isFavorite: note.isFavorite,
                      tags: note.tags,
                      isHorizontal: false,
                      onDelete: () => _cubit.deleteNote(note.id),
                      onToggleFavorite: () => _cubit.toggleFavorite(note.id),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = _selectedFilter == value;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? const Color(0xFF0D0D0D) : const Color(0xFFF5F5F5),
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          fontSize: 13,
        ),
      ),
      selected: isSelected,
      selectedColor: const Color(0xFFE8754A),
      backgroundColor: const Color(0xFF232323),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? const Color(0xFFE8754A) : const Color(0xFF2E2E2E),
        ),
      ),
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedFilter = value;
          });
        }
      },
    );
  }

  List<Widget> _buildVerticalNotesList(
    BuildContext context, {
    required List<NoteItem> notes,
    required String emptyMessage,
    required String emptySubmessage,
  }) {
    if (notes.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Center(
            child: Column(
              children: [
                const Icon(
                  Icons.star_border,
                  size: 48,
                  color: Color(0xFF2E2E2E),
                ),
                const SizedBox(height: 12),
                Text(
                  emptyMessage,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  emptySubmessage,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF616161),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return notes.map((note) {
      return NoteCard(
        id: note.id,
        title: note.title,
        progress: note.progress,
        isCompleted: note.isCompleted,
        isFavorite: note.isFavorite,
        tags: note.tags,
        isHorizontal: false,
        onDelete: () => _cubit.deleteNote(note.id),
        onToggleFavorite: () => _cubit.toggleFavorite(note.id),
      );
    }).toList();
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const NotsmithLogo(size: 96),
          const SizedBox(height: 16),
          const Text(
            'Your library is empty',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFFF5F5F5),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Create your first note to get started',
            style: TextStyle(color: Color(0xFF616161)),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go('/editor'),
            icon: const Icon(Icons.add),
            label: const Text('Create note'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
              foregroundColor: const Color(0xFF0D0D0D),
            ),
          ),
        ],
      ),
    );
  }
}
