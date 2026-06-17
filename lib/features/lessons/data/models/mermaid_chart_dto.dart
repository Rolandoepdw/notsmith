import 'package:freezed_annotation/freezed_annotation.dart';

part 'mermaid_chart_dto.freezed.dart';
part 'mermaid_chart_dto.g.dart';

@freezed
abstract class MermaidChartDto with _$MermaidChartDto {
  const factory MermaidChartDto({
    required String id,
    required String lessonId,
    required String definition,
  }) = _MermaidChartDto;

  factory MermaidChartDto.fromJson(Map<String, dynamic> json) =>
      _$MermaidChartDtoFromJson(json);
}
