import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/core/storage/unisono_database.dart' as db;
import 'package:unisono/features/groups/data/datasources/group_local_data_source.dart';
import 'package:unisono/features/groups/domain/entities/group.dart' as domain;
import 'package:unisono/features/groups/domain/entities/group_member.dart' as domain_member;

@Injectable(as: GroupLocalDataSource)
class GroupLocalDataSourceImpl implements GroupLocalDataSource {
  final db.UnisonoDatabase _database;

  GroupLocalDataSourceImpl(this._database);

  @override
  Future<domain.Group> createGroup(String name, String joinCode) async {
    final companion = db.GroupsCompanion.insert(
      name: name,
      inviteCode: joinCode,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final row = await _database.into(_database.groups).insertReturning(companion);
    return _mapGroup(row);
  }

  @override
  Future<domain.Group?> getGroupByJoinCode(String joinCode) async {
    final query = _database.select(_database.groups)
      ..where((t) => t.inviteCode.equals(joinCode));
    
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapGroup(row);
  }

  @override
  Future<domain_member.GroupMember> addMember(String groupId, String userId, domain_member.GroupRole role) async {
    final companion = db.GroupMembersCompanion.insert(
      groupId: groupId,
      userId: userId,
      role: role.name,
      joinedAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final row = await _database.into(_database.groupMembers).insertReturning(companion);
    return _mapMember(row);
  }

  @override
  Future<domain_member.GroupMember> updateMemberRole(String groupId, String targetUserId, domain_member.GroupRole newRole) async {
    final query = _database.update(_database.groupMembers)
      ..where((t) => t.groupId.equals(groupId) & t.userId.equals(targetUserId));
    
    final rowsUpdated = await query.writeReturning(db.GroupMembersCompanion(
      role: Value(newRole.name),
      updatedAt: Value(DateTime.now()),
    ));
    
    if (rowsUpdated.isEmpty) {
      throw Exception('Member not found');
    }
    return _mapMember(rowsUpdated.first);
  }

  @override
  Future<domain_member.GroupMember?> getMember(String groupId, String userId) async {
    final query = _database.select(_database.groupMembers)
      ..where((t) => t.groupId.equals(groupId) & t.userId.equals(userId));
    
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapMember(row);
  }

  @override
  Future<List<domain.Group>> getMyGroups(String userId) async {
    final query = _database.select(_database.groups).join([
      innerJoin(
        _database.groupMembers, 
        _database.groupMembers.groupId.equalsExp(_database.groups.id)
      ),
    ])..where(_database.groupMembers.userId.equals(userId));

    final rows = await query.get();
    return rows.map((r) => _mapGroup(r.readTable(_database.groups))).toList();
  }

  @override
  Future<List<domain_member.GroupMember>> getGroupMembers(String groupId) async {
    final query = _database.select(_database.groupMembers)
      ..where((t) => t.groupId.equals(groupId));
    
    final rows = await query.get();
    return rows.map(_mapMember).toList();
  }

  domain.Group _mapGroup(db.Group row) {
    return domain.Group(
      id: row.id,
      name: row.name,
      joinCode: row.inviteCode,
      createdAt: row.createdAt,
    );
  }

  domain_member.GroupMember _mapMember(db.GroupMember row) {
    return domain_member.GroupMember(
      id: row.id,
      groupId: row.groupId,
      userId: row.userId,
      role: domain_member.GroupRole.values.byName(row.role),
      joinedAt: row.joinedAt,
    );
  }
}
