import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/auth/presentation/pages/login_page.dart';
import 'package:notsmith/features/lessons/presentation/pages/home_page.dart';
import 'package:notsmith/features/lessons/presentation/pages/lesson_reader_page.dart';
import 'package:notsmith/features/editor/presentation/pages/editor_page.dart';

/// Configuración de rutas de Notsmith
abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/lesson/:id',
        name: 'lesson',
        builder: (context, state) => LessonReaderPage(
          lessonId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/editor',
        name: 'editor',
        builder: (context, state) => const EditorPage(),
      ),
      GoRoute(
        path: '/editor/:id',
        name: 'editor-edit',
        builder: (context, state) => EditorPage(
          lessonId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: '/library',
        name: 'library',
        builder: (context, state) => const _PlaceholderPage(title: 'Library'),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const _PlaceholderPage(title: 'Settings'),
      ),
      GoRoute(
        path: '/collection/:id',
        name: 'collection',
        builder: (context, state) => _PlaceholderPage(
          title: 'Collection ${state.pathParameters['id']}',
        ),
      ),
    ],
  );
}

/// Página placeholder hasta que se implementen las pantallas reales
class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
