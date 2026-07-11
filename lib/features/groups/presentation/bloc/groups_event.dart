import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';

part 'groups_event.freezed.dart';

@freezed
class GroupsEvent with _$GroupsEvent {
  const factory GroupsEvent.loadMyGroups() = LoadMyGroups;
  const factory GroupsEvent.createGroup(String name) = CreateGroupEvent;
  const factory GroupsEvent.joinGroup(String joinCode) = JoinGroupEvent;
  const factory GroupsEvent.selectGroup(String groupId) = SelectGroupEvent;
  const factory GroupsEvent.updateMemberRole(String targetUserId, GroupRole newRole) = UpdateMemberRoleEvent;
}
