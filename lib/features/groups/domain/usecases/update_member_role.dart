import 'package:fpdart/fpdart.dart' hide Group;
import 'package:injectable/injectable.dart';
import '../entities/group_member.dart';
import '../repositories/group_repository.dart';

@injectable
class UpdateMemberRole {
  final GroupRepository repository;

  UpdateMemberRole(this.repository);

  Future<Either<String, GroupMember>> call(String groupId, String targetUserId, GroupRole newRole) async {
    if (groupId.isEmpty || targetUserId.isEmpty) {
      return const Left('Group ID and Target User ID must not be empty');
    }
    return repository.updateMemberRole(groupId, targetUserId, newRole);
  }
}
