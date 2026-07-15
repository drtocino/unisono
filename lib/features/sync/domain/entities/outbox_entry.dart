import 'package:freezed_annotation/freezed_annotation.dart';

part 'outbox_entry.freezed.dart';
part 'outbox_entry.g.dart';

@freezed
sealed class OutboxEntry with _$OutboxEntry {
  const factory OutboxEntry({
    required String operationId,
    required String entityType,
    required String entityId,
    String? fieldName,
    String? oldValue,
    String? newValue,
    required String operationType, // 'INSERT', 'UPDATE', 'DELETE'
    required String hlcTimestamp,
    required String userId,
    @Default('pending') String status, // 'pending', 'processing', 'completed', 'failed'
    @Default(0) int retryCount,
    required DateTime createdAt,
  }) = _OutboxEntry;

  factory OutboxEntry.fromJson(Map<String, dynamic> json) => _$OutboxEntryFromJson(json);
}
