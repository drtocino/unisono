import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class ConfigureAutoScroll {
  Future<Either<String, void>> call(double pixelsPerSecond) async {
    if (pixelsPerSecond < 0) {
      return const Left('Scroll speed must be positive');
    }
    // Might persist scroll speed preferences per-song or globally in the future
    return const Right(null);
  }
}
