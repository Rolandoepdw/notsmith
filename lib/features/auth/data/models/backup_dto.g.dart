// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackupDto _$BackupDtoFromJson(Map<String, dynamic> json) => _BackupDto(
  id: json['id'] as String,
  userId: json['userId'] as String,
  fileId: json['fileId'] as String,
  fileName: json['fileName'] as String,
  fileSize: (json['fileSize'] as num?)?.toInt(),
  createdAt: (json['createdAt'] as num).toInt(),
  status: json['status'] as String? ?? 'completed',
);

Map<String, dynamic> _$BackupDtoToJson(_BackupDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'fileId': instance.fileId,
      'fileName': instance.fileName,
      'fileSize': instance.fileSize,
      'createdAt': instance.createdAt,
      'status': instance.status,
    };
