import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notsmith/features/auth/domain/entities/user.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String email,
    String? displayName,
    String? photoUrl,
    required int createdAt,
    int? lastLoginAt,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

extension UserDtoX on UserDto {
  User toEntity() => User(
        id: id,
        email: email,
        displayName: displayName,
        photoUrl: photoUrl,
        createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
        lastLoginAt: lastLoginAt != null
            ? DateTime.fromMillisecondsSinceEpoch(lastLoginAt!)
            : null,
      );
}
