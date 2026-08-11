import 'package:injectable/injectable.dart';
import '../../domain/entities/annotation.dart';
import '../../domain/repositories/annotation_repository.dart';

@Injectable(as: AnnotationRepository)
class AnnotationRepositoryImpl implements AnnotationRepository {
  final Map<String, List<Annotation>> _annotations = {};

  @override
  Future<List<Annotation>> getAnnotations(String sheetId) async {
    return _annotations[sheetId] ?? [];
  }

  @override
  Future<void> saveAnnotation(String sheetId, Annotation annotation) async {
    final list = _annotations[sheetId] ?? [];
    list.add(annotation);
    _annotations[sheetId] = list;
  }
}
