import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notsmith/core/di/injection.dart';
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/home_cubit.dart';
import 'package:notsmith/features/lessons/presentation/cubit/lesson_reader_cubit.dart';
import 'package:notsmith/features/editor/presentation/cubit/editor_cubit.dart';
import 'package:notsmith/features/import_export/presentation/cubit/import_export_cubit.dart';
import 'package:notsmith/features/ai_assistant/presentation/cubit/ai_cubit.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';

class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => getIt<AuthCubit>(),
        ),
        BlocProvider<HomeCubit>(
          create: (_) => getIt<HomeCubit>(),
        ),
        BlocProvider<LessonReaderCubit>(
          create: (_) => getIt<LessonReaderCubit>(),
        ),
        BlocProvider<EditorCubit>(
          create: (_) => getIt<EditorCubit>(),
        ),
        BlocProvider<ImportExportCubit>(
          create: (_) => ImportExportCubit(),
        ),
        BlocProvider<AiCubit>(
          create: (_) => getIt<AiCubit>(),
        ),
      ],
      child: child,
    );
  }
}
