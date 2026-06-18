import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/import_export/data/services/export_service.dart';
import 'package:notsmith/features/import_export/data/services/import_service.dart';
import 'package:notsmith/features/lessons/domain/entities/lesson.dart';

part 'import_export_cubit.freezed.dart';

@freezed
abstract class ImportExportState with _$ImportExportState {
  const factory ImportExportState({
    @Default(ImportExportStatus.initial) ImportExportStatus status,
    String? filePath,
    String? error,
  }) = _ImportExportState;
}

enum ImportExportStatus { initial, importing, exporting, success, error }

class ImportExportCubit extends Cubit<ImportExportState> {
  ImportExportCubit() : super(const ImportExportState());

  Future<void> importFromPicker() async {
    emit(state.copyWith(status: ImportExportStatus.importing));
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['nsmith'],
      );
      if (result == null || result.files.isEmpty) {
        emit(state.copyWith(status: ImportExportStatus.initial));
        return;
      }
      final path = result.files.single.path!;
      final lesson = await ImportService.instance.importNote(path);
      emit(state.copyWith(
        status: ImportExportStatus.success,
        filePath: path,
      ));
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[ImportExportCubit] importFromPicker error: $e\n$stackTrace');
      emit(state.copyWith(
        status: ImportExportStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<String?> exportNote(Lesson lesson) async {
    emit(state.copyWith(status: ImportExportStatus.exporting));
    try {
      final path = await ExportService.instance.exportNote(lesson);
      emit(state.copyWith(
        status: ImportExportStatus.success,
        filePath: path,
      ));
      return path;
    } catch (e, stackTrace) {
      // ignore: avoid_print
      print('[ImportExportCubit] exportNote error: $e\n$stackTrace');
      emit(state.copyWith(
        status: ImportExportStatus.error,
        error: e.toString(),
      ));
      return null;
    }
  }

  void reset() => emit(const ImportExportState());
}
