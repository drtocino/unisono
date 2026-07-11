import 'package:fpdart/fpdart.dart' hide Group;
import 'package:injectable/injectable.dart';
import '../entities/group.dart';
import '../repositories/group_repository.dart';

@injectable
class JoinGroup {
  final GroupRepository repository;

  JoinGroup(this.repository);

  Future<Either<String, Group>> call(String joinCode) async {
    if (joinCode.trim().isEmpty) {
      return const Left('Join code cannot be empty');
    }
    return repository.joinGroup(joinCode);
  }
}
