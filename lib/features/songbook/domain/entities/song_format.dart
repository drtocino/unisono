import 'package:freezed_annotation/freezed_annotation.dart';

part 'song_format.freezed.dart';

@freezed
sealed class SongFormat with _$SongFormat {
  const factory SongFormat({
    required String id,
    required String songId,
    required String formatType,
    required String content,
    String? metadata,
    required String syncStatus,
    @Default(1) int version,
  }) = _SongFormat;
}
