import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_segment.freezed.dart';

@freezed
abstract class ContentSegment with _$ContentSegment {
  const factory ContentSegment.text({
    required String markdown,
  }) = TextSegment;

  const factory ContentSegment.question({
    required String questionId,
  }) = QuestionSegment;

  const factory ContentSegment.mermaid({
    required String chartId,
  }) = MermaidSegment;

  const factory ContentSegment.image({
    required String assetId,
  }) = ImageSegment;

  const factory ContentSegment.audio({
    required String assetId,
  }) = AudioSegment;
}
