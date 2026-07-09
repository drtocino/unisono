import 'package:freezed_annotation/freezed_annotation.dart';

part 'song.freezed.dart';

@freezed
sealed class Song with _$Song {
  const factory Song({
    required String id,
    required String title,
    String? artist,
    String? key,
    int? tempo,
    String? timeSignature,
    @Default([]) List<String> tags,
    required String ownerType,
    required String ownerId,
    String? linkedSongId,
    String? syncStatus,
    @Default(1) int version,
  }) = _Song;
}
