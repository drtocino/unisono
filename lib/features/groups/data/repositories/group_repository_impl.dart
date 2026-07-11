import 'dart:math';
import 'package:fpdart/fpdart.dart' hide Group;
import 'package:injectable/injectable.dart';
import 'package:unisono/core/auth/ports/auth_port.dart';
import 'package:unisono/features/groups/data/datasources/group_local_data_source.dart';
import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';
import 'package:unisono/features/groups/domain/repositories/group_repository.dart';

@Injectable(as: GroupRepository)
class GroupRepositoryImpl implements GroupRepository {
  final GroupLocalDataSource localDataSource;
  final AuthPort authPort;

  GroupRepositoryImpl(
    this.localDataSource,
    this.authPort,
  );

  String get _currentUserId {
    final id = authPort.currentUserId;
    if (id == null) throw Exception('User not authenticated');
    return id;
  }

  @override
  Future<Either<String, Group>> createGroup(String name) async {
    try {
      final joinCode = _generateJoinCode();
      final group = await localDataSource.createGroup(name, joinCode);
      await localDataSource.addMember(group.id, _currentUserId, GroupRole.owner);
      return Right(group);
    } catch (e) {
      return Left('Failed to create group: $e');
    }
  }

  @override
  Future<Either<String, Group>> joinGroup(String joinCode) async {
    try {
      final group = await localDataSource.getGroupByJoinCode(joinCode);
      if (group == null) {
        return const Left('Invalid join code');
      }
      
      final existingMember = await localDataSource.getMember(group.id, _currentUserId);
      if (existingMember != null) {
        return const Left('You are already a member of this group');
      }

      await localDataSource.addMember(group.id, _currentUserId, GroupRole.member);
      return Right(group);
    } catch (e) {
      return Left('Failed to join group: $e');
    }
  }

  @override
  Future<Either<String, GroupMember>> updateMemberRole(String groupId, String targetUserId, GroupRole newRole) async {
    try {
      final requester = await localDataSource.getMember(groupId, _currentUserId);
      if (requester == null) {
        return const Left('You are not a member of this group');
      }

      if (requester.role != GroupRole.owner && requester.role != GroupRole.admin) {
        return const Left('Insufficient permissions to update roles');
      }

      final updatedMember = await localDataSource.updateMemberRole(groupId, targetUserId, newRole);
      return Right(updatedMember);
    } catch (e) {
      return Left('Failed to update member role: $e');
    }
  }

  @override
  Future<Either<String, List<Group>>> getMyGroups() async {
    try {
      final groups = await localDataSource.getMyGroups(_currentUserId);
      return Right(groups);
    } catch (e) {
      return Left('Failed to fetch groups: $e');
    }
  }

  @override
  Future<Either<String, List<GroupMember>>> getGroupMembers(String groupId) async {
    try {
      final members = await localDataSource.getGroupMembers(groupId);
      return Right(members);
    } catch (e) {
      return Left('Failed to fetch group members: $e');
    }
  }

  String _generateJoinCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(Iterable.generate(
      6,
      (_) => chars.codeUnitAt(random.nextInt(chars.length)),
    ));
  }
}
