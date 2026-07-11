import 'package:fpdart/fpdart.dart' hide Group;
import '../entities/group.dart';
import '../entities/group_member.dart';

abstract class GroupRepository {
  Future<Either<String, Group>> createGroup(String name);
  Future<Either<String, Group>> joinGroup(String joinCode);
  Future<Either<String, GroupMember>> updateMemberRole(String groupId, String targetUserId, GroupRole newRole);
  Future<Either<String, List<Group>>> getMyGroups();
  Future<Either<String, List<GroupMember>>> getGroupMembers(String groupId);
}
