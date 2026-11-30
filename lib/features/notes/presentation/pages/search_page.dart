import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/notes/domain/entities/note.dart';
import 'package:notsmith/features/notes/domain/use_cases.dart';
import 'package:notsmith/shared/widgets/note_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _searchController = TextEditingController();
  List<Note> _results = [];
  bool _isSearching = false;
  String _currentQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _isSearching = false;
        _currentQuery = '';
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _currentQuery = query;
    });

    try {
      final useCase = context.read<SearchNotesUseCase>();
      final results = await useCase(query);
      setState(() {
        _results = results;
        _isSearching = false;
      });
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[SearchPage] error: $e\n$stackTrace');
      setState(() {
        _results = [];
        _isSearching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/');
            }
          },
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search... #tag',
            hintStyle: TextStyle(color: Color(0xFF616161)),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Color(0xFFF5F5F5), fontSize: 16),
          onChanged: _search,
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, color: Color(0xFF9E9E9E)),
              onPressed: () {
                _searchController.clear();
                _search('');
              },
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isSearching) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFFE8754A)));
    }

    if (_currentQuery.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 64, color: Color(0xFF252525)),
            SizedBox(height: 16),
            Text(
              'Search by title, content or #tag',
              style: TextStyle(color: Color(0xFF616161)),
            ),
          ],
        ),
      );
    }

    if (_results.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Color(0xFF252525)),
            SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(color: Color(0xFF616161)),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final note = _results[index];
        final progress = note.progress;
        final percent = progress == null
            ? 0
            : progress.totalQuestions > 0
                ? ((progress.questionsAnswered / progress.totalQuestions) * 100)
                    .round()
                    .clamp(0, 100)
                    .toInt()
                : (progress.completed ? 100 : 0);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: NoteCard(
            id: note.id,
            title: note.title,
            progress: percent,
            isCompleted: note.progress?.completed ?? false,
            isFavorite: note.isFavorite,
            tags: note.tags,
            keySuffix: 'search',
            onDelete: () async {
              await context.read<DeleteNoteUseCase>()(note.id);
              await _search(_currentQuery);
            },
            onToggleFavorite: () async {
              await context.read<ToggleFavoriteUseCase>()(note.id);
              await _search(_currentQuery);
            },
          ),
        );
      },
    );
  }
}
