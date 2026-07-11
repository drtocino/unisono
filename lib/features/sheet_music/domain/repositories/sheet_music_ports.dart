import '../entities/annotation.dart';

abstract class AnnotationRepository {
  Future<List<Annotation>> getAnnotationsForSheet(String sheetId);
  Future<void> saveAnnotations(String sheetId, List<Annotation> annotations);
}

abstract class SheetMusicRenderPort {
  Future<RenderedPage?> renderSheet(String data, {int page = 1});
}
