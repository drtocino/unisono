import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_bloc.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_state.dart';
import 'package:unisono/features/sheet_music/presentation/bloc/sheet_music_event.dart';
import 'package:unisono/features/sheet_music/domain/repositories/sheet_music_ports.dart';
import 'package:unisono/features/sheet_music/domain/entities/annotation.dart';

class FakeAnnotationRepository implements AnnotationRepository {
  final Map<String, List<Annotation>> _cache = {};
  @override
  Future<List<Annotation>> getAnnotationsForSheet(String sheetId) async =>
      _cache[sheetId] ?? [];
  @override
  Future<void> saveAnnotations(
    String sheetId,
    List<Annotation> annotations,
  ) async => _cache[sheetId] = annotations;
}

class FakeSheetMusicRenderPort implements SheetMusicRenderPort {
  @override
  Future<RenderedDocument?> renderSheet(String data) async {
    if (data.isEmpty) return null;
    return RenderedDocument(
      pages: ['<svg>Page 1</svg>', '<svg>Page 2</svg>', '<svg>Page 3</svg>'],
    );
  }
}

// Since file_picker is a platform plugin, we mock the platform channel or we can just
// inject a file picker wrapper if we want to be strict. For this integration test,
// we'll pass the file content directly simulating what happens after pick.
// The Bloc will have a loadFileContent event.

void main() {
  group('SheetMusicBloc Integration', () {
    late SheetMusicBloc bloc;
    late FakeSheetMusicRenderPort renderPort;
    late FakeAnnotationRepository annotationRepo;

    setUp(() {
      renderPort = FakeSheetMusicRenderPort();
      annotationRepo = FakeAnnotationRepository();
      bloc = SheetMusicBloc(
        renderPort: renderPort,
        annotationRepository: annotationRepo,
      );
    });

    tearDown(() {
      bloc.close();
    });

    blocTest<SheetMusicBloc, SheetMusicState>(
      'emits loaded state with rendered SVG when a valid file is loaded',
      build: () => bloc,
      act: (bloc) => bloc.add(
        const SheetMusicEvent.loadFileContent('song123', '<mei>...</mei>'),
      ),
      expect: () => [
        const SheetMusicState.loading(),
        const SheetMusicState.viewing(
          sheetId: 'song123',
          pagesSvgContent: ['<svg>Page 1</svg>', '<svg>Page 2</svg>', '<svg>Page 3</svg>'],
          currentPage: 1,
          totalPages: 3,
          annotations: [],
        ),
      ],
    );

    blocTest<SheetMusicBloc, SheetMusicState>(
      'emits error state when file loading fails (e.g. empty file)',
      build: () => bloc,
      act: (bloc) =>
          bloc.add(const SheetMusicEvent.loadFileContent('song123', '')),
      expect: () => [
        const SheetMusicState.loading(),
        const SheetMusicState.error('Failed to parse sheet music data'),
      ],
    );
  });
}
