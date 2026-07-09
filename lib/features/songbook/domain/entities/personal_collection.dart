import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_collection.freezed.dart';

@freezed
sealed class PersonalCollection with _$PersonalCollection {
  const factory PersonalCollection({
    required String id,
    required String name,
    String? description,
    required String ownerId,
    @Default([]) List<String> songIds,
    required String syncStatus,
    @Default(1) int version,
  }) = _PersonalCollection;
}
