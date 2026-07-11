import 'package:injectable/injectable.dart';
import '../../domain/entities/annotation.dart';
import '../../domain/repositories/sheet_music_ports.dart';

@Injectable(as: AnnotationRepository)
class AnnotationRepositoryImpl implements AnnotationRepository {
  // In a real implementation, this would use UnisonoDatabase or a similar local storage engine.
  // For the current phase (Phase 6), we'll implement an in-memory cache to support the UI overlay.
  final Map<String, List<Annotation>> _cache = {};

  @override
  Future<List<Annotation>> getAnnotationsForSheet(String sheetId) async {
    return _cache[sheetId] ?? [];
  }

  @override
  Future<void> saveAnnotations(String sheetId, List<Annotation> annotations) async {
    _cache[sheetId] = List.unmodifiable(annotations);
  }
}
