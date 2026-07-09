import 'unisono_database.dart';
import 'package:injectable/injectable.dart';

@injectable
class DatabaseAdapter {
  final UnisonoDatabase db;

  DatabaseAdapter(this.db);

  Future<T> transaction<T>(Future<T> Function() action) {
    return db.transaction(action);
  }
}
