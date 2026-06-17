import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup.freezed.dart';

@freezed
abstract class Backup with _$Backup {
  const factory Backup({
    required String id,
    required String userId,
    required String fileId,
    required String fileName,
    int? fileSize,
    required DateTime createdAt,
    @Default('completed') String status,
  }) = _Backup;
}
