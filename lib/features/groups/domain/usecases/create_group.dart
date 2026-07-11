import 'package:fpdart/fpdart.dart' hide Group;
import 'package:injectable/injectable.dart';
import '../entities/group.dart';
import '../repositories/group_repository.dart';

@injectable
class CreateGroup {
  final GroupRepository repository;

  CreateGroup(this.repository);

  Future<Either<String, Group>> call(String name) async {
    if (name.trim().isEmpty) {
      return const Left('Group name cannot be empty');
    }
    return repository.createGroup(name);
  }
}
