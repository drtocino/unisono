import 'package:freezed_annotation/freezed_annotation.dart';

part 'playlist.freezed.dart';
part 'playlist.g.dart';

@freezed
sealed class Playlist with _$Playlist {
  const factory Playlist({
    required String id,
    required String groupId,
    required String name,
    DateTime? serviceDate,
    String? serviceType,
    String? notes,
    @Default(false) bool isLocked,
    String? lockedBy,
    DateTime? lockedAt,
    required String createdBy,
    required DateTime createdAt,
  }) = _Playlist;

  factory Playlist.fromJson(Map<String, dynamic> json) => _$PlaylistFromJson(json);
}
