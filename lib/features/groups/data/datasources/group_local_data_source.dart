import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';

abstract class GroupLocalDataSource {
  Future<Group> createGroup(String name, String joinCode);
  Future<Group?> getGroupByJoinCode(String joinCode);
  Future<GroupMember> addMember(String groupId, String userId, GroupRole role);
  Future<GroupMember> updateMemberRole(String groupId, String targetUserId, GroupRole newRole);
  Future<GroupMember?> getMember(String groupId, String userId);
  Future<List<Group>> getMyGroups(String userId);
  Future<List<GroupMember>> getGroupMembers(String groupId);
}
