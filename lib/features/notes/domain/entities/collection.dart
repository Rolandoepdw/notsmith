import 'package:freezed_annotation/freezed_annotation.dart';

part 'collection.freezed.dart';

@freezed
abstract class Collection with _$Collection {
  const factory Collection({
    required String id,
    required String name,
    String? icon,
    String? color,
    @Default(0) int sortOrder,
    required DateTime createdAt,
  }) = _Collection;
}
