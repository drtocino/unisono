import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide Group;
import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';
import 'package:unisono/features/groups/domain/repositories/group_repository.dart';
import 'package:unisono/features/groups/domain/usecases/create_group.dart';
import 'package:unisono/features/groups/domain/usecases/join_group.dart';
import 'package:unisono/features/groups/domain/usecases/update_member_role.dart';

class MockGroupRepository implements GroupRepository {
  @override
  Future<Either<String, Group>> createGroup(String name) async {
    if (name == 'fail') return const Left('Error');
    return Right(Group(
      id: 'g1',
      name: name,
      joinCode: 'CODE123',
      createdAt: DateTime(2023),
    ));
  }

  @override
  Future<Either<String, Group>> joinGroup(String joinCode) async {
    if (joinCode == 'invalid') return const Left('Invalid code');
    return Right(Group(
      id: 'g2',
      name: 'Joined Group',
      joinCode: joinCode,
      createdAt: DateTime(2023),
    ));
  }

  @override
  Future<Either<String, GroupMember>> updateMemberRole(String groupId, String targetUserId, GroupRole newRole) async {
    if (groupId == 'fail') return const Left('Error');
    return Right(GroupMember(
      id: 'gm1',
      groupId: groupId,
      userId: targetUserId,
      role: newRole,
      joinedAt: DateTime(2023),
    ));
  }

  @override
  Future<Either<String, List<Group>>> getMyGroups() async => const Right([]);

  @override
  Future<Either<String, List<GroupMember>>> getGroupMembers(String groupId) async => const Right([]);
}

void main() {
  late MockGroupRepository repository;
  late CreateGroup createGroup;
  late JoinGroup joinGroup;
  late UpdateMemberRole updateMemberRole;

  setUp(() {
    repository = MockGroupRepository();
    createGroup = CreateGroup(repository);
    joinGroup = JoinGroup(repository);
    updateMemberRole = UpdateMemberRole(repository);
  });

  group('CreateGroup', () {
    test('should return Group when name is valid', () async {
      final result = await createGroup('Worship Team');
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) {
          expect(r.name, 'Worship Team');
          expect(r.joinCode, 'CODE123');
        },
      );
    });

    test('should return Left when name is empty', () async {
      final result = await createGroup('   ');
      expect(result.isLeft(), true);
    });
  });

  group('JoinGroup', () {
    test('should return Group when join code is valid', () async {
      final result = await joinGroup('VALID123');
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) {
          expect(r.joinCode, 'VALID123');
        },
      );
    });

    test('should return Left when join code is empty', () async {
      final result = await joinGroup('');
      expect(result.isLeft(), true);
    });
  });

  group('UpdateMemberRole', () {
    test('should return updated member when valid inputs', () async {
      final result = await updateMemberRole('g1', 'u1', GroupRole.admin);
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) {
          expect(r.role, GroupRole.admin);
          expect(r.userId, 'u1');
        },
      );
    });

    test('should return Left when ID is empty', () async {
      final result = await updateMemberRole('', 'u1', GroupRole.admin);
      expect(result.isLeft(), true);
    });
  });
}
