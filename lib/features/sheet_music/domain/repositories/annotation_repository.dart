import '../entities/annotation.dart';

abstract class AnnotationRepository {
  Future<List<Annotation>> getAnnotations(String sheetId);
  Future<void> saveAnnotation(String sheetId, Annotation annotation);
}
