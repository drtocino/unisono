import 'package:freezed_annotation/freezed_annotation.dart';

part 'playlist_item.freezed.dart';
part 'playlist_item.g.dart';

@freezed
sealed class PlaylistItem with _$PlaylistItem {
  const factory PlaylistItem({
    required String id,
    required String playlistId,
    required String songId,
    required int sortOrder,
    required DateTime createdAt,
  }) = _PlaylistItem;

  factory PlaylistItem.fromJson(Map<String, dynamic> json) => _$PlaylistItemFromJson(json);
}
