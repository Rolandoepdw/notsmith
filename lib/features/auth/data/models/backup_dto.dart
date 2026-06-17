import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/auth/domain/entities/backup.dart';

part 'backup_dto.freezed.dart';
part 'backup_dto.g.dart';

@freezed
abstract class BackupDto with _$BackupDto {
  const factory BackupDto({
    required String id,
    required String userId,
    required String fileId,
    required String fileName,
    int? fileSize,
    required int createdAt,
    @Default('completed') String status,
  }) = _BackupDto;

  factory BackupDto.fromJson(Map<String, dynamic> json) =>
      _$BackupDtoFromJson(json);
}

extension BackupDtoX on BackupDto {
  Backup toEntity() => Backup(
        id: id,
        userId: userId,
        fileId: fileId,
        fileName: fileName,
        fileSize: fileSize,
        createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
        status: status,
      );
}
