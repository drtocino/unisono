import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';

part 'groups_state.freezed.dart';

@freezed
abstract class GroupsState with _$GroupsState {
  const factory GroupsState({
    @Default(false) bool isLoading,
    @Default([]) List<Group> myGroups,
    Group? selectedGroup,
    @Default([]) List<GroupMember> selectedGroupMembers,
    String? error,
    String? successMessage,
  }) = _GroupsState;
}
