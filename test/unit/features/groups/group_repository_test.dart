import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/groups/data/datasources/group_local_data_source.dart';
import 'package:unisono/features/groups/data/repositories/group_repository_impl.dart';
import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';
import 'package:unisono/core/auth/ports/auth_port.dart';

class MockGroupLocalDataSource implements GroupLocalDataSource {
  final Map<String, Group> groups = {};
  final List<GroupMember> members = [];

  @override
  Future<Group> createGroup(String name, String joinCode) async {
    final group = Group(
      id: 'g_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      joinCode: joinCode,
      createdAt: DateTime.now(),
    );
    groups[group.id] = group;
    return group;
  }

  @override
  Future<Group?> getGroupByJoinCode(String joinCode) async {
    for (final group in groups.values) {
      if (group.joinCode == joinCode) return group;
    }
    return null;
  }

  @override
  Future<GroupMember> addMember(String groupId, String userId, GroupRole role) async {
    final member = GroupMember(
      id: 'gm_${DateTime.now().millisecondsSinceEpoch}',
      groupId: groupId,
      userId: userId,
      role: role,
      joinedAt: DateTime.now(),
    );
    members.add(member);
    return member;
  }

  @override
  Future<GroupMember> updateMemberRole(String groupId, String targetUserId, GroupRole newRole) async {
    final index = members.indexWhere((m) => m.groupId == groupId && m.userId == targetUserId);
    if (index == -1) throw Exception('Member not found');
    
    final updated = members[index].copyWith(role: newRole);
    members[index] = updated;
    return updated;
  }
  
  @override
  Future<GroupMember?> getMember(String groupId, String userId) async {
    try {
      return members.firstWhere((m) => m.groupId == groupId && m.userId == userId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Group>> getMyGroups(String userId) async {
    final myGroupIds = members.where((m) => m.userId == userId).map((m) => m.groupId).toSet();
    return groups.values.where((g) => myGroupIds.contains(g.id)).toList();
  }

  @override
  Future<List<GroupMember>> getGroupMembers(String groupId) async {
    return members.where((m) => m.groupId == groupId).toList();
  }
}

class MockAuthPort implements AuthPort {
  final String? _currentUserId = 'user_123';

  @override
  String? get currentUserId => _currentUserId;

  @override
  String? get currentUserEmail => 'test@test.com';

  @override
  Stream<String?> get authStateChanges => const Stream.empty();

  @override
  Future<void> signIn({required String email, required String password}) async {}

  @override
  Future<void> signOut() async {}

  @override
  Future<void> signUp({required String email, required String password}) async {}
}

void main() {
  late MockGroupLocalDataSource localDataSource;
  late MockAuthPort authPort;
  late GroupRepositoryImpl repository;
  const currentUserId = 'user_123';

  setUp(() {
    localDataSource = MockGroupLocalDataSource();
    authPort = MockAuthPort();
    repository = GroupRepositoryImpl(localDataSource, authPort);
  });

  group('GroupRepositoryImpl', () {
    test('createGroup should create a group and assign the creator as owner', () async {
      final result = await repository.createGroup('Worship Band');
      
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) async {
          expect(r.name, 'Worship Band');
          expect(r.joinCode.length, 6); // standard 6 char code

          // verify member was created as owner
          final member = await localDataSource.getMember(r.id, currentUserId);
          expect(member, isNotNull);
          expect(member!.role, GroupRole.owner);
        }
      );
    });

    test('joinGroup should add user as member to existing group', () async {
      final group = await localDataSource.createGroup('Another Band', 'JOIN12');
      
      final result = await repository.joinGroup('JOIN12');
      
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) async {
          expect(r.id, group.id);
          
          final member = await localDataSource.getMember(r.id, currentUserId);
          expect(member, isNotNull);
          expect(member!.role, GroupRole.member); // default role
        }
      );
    });

    test('updateMemberRole should fail if requester is not admin or owner', () async {
      final group = await localDataSource.createGroup('Band', 'CODE11');
      await localDataSource.addMember(group.id, currentUserId, GroupRole.member); // Requester is member
      await localDataSource.addMember(group.id, 'target_user', GroupRole.member);
      
      final result = await repository.updateMemberRole(group.id, 'target_user', GroupRole.admin);
      
      expect(result.isLeft(), true);
      result.fold(
        (l) => expect(l, 'Insufficient permissions to update roles'),
        (r) => fail('Should be left')
      );
    });

    test('updateMemberRole should succeed if requester is admin', () async {
      final group = await localDataSource.createGroup('Band', 'CODE11');
      await localDataSource.addMember(group.id, currentUserId, GroupRole.admin); // Requester is admin
      await localDataSource.addMember(group.id, 'target_user', GroupRole.member);
      
      final result = await repository.updateMemberRole(group.id, 'target_user', GroupRole.admin);
      
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be right'),
        (r) => expect(r.role, GroupRole.admin)
      );
    });
  });
}
