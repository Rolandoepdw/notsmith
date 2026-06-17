import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/ai_assistant/data/services/ai_service.dart';
import 'package:notsmith/features/ai_assistant/domain/entities/snapshot.dart';

part 'ai_state.freezed.dart';

@freezed
abstract class AiState with _$AiState {
  const factory AiState.idle() = _AiIdle;
  const factory AiState.loading() = _AiLoading;
  const factory AiState.responding(AiResponse response) = _AiResponding;
  const factory AiState.error(String message) = _AiError;
}

class AiCubit extends Cubit<AiState> {
  final AiService _aiService;

  AiCubit({required AiService aiService})
      : _aiService = aiService,
        super(const AiState.idle());

  Future<void> sendPrompt(String prompt, String currentContent) async {
    emit(const AiState.loading());
    try {
      final response = await _aiService.sendPrompt(
        prompt: prompt,
        currentContent: currentContent,
      );
      emit(AiState.responding(response));
    } catch (e) {
      emit(AiState.error(e.toString()));
    }
  }

  void applyChanges() {
    // TODO: Create snapshot and apply changes to editor
    emit(const AiState.idle());
  }

  void discardChanges() {
    emit(const AiState.idle());
  }

  void restoreSnapshot(EditorSnapshot snapshot) {
    // TODO: Restore editor state from snapshot
    emit(const AiState.idle());
  }
}
