import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'sheet_music_event.dart';
import 'sheet_music_state.dart';
import '../../domain/repositories/sheet_music_ports.dart';

@injectable
class SheetMusicBloc extends Bloc<SheetMusicEvent, SheetMusicState> {
  final SheetMusicRenderPort renderPort;
  final AnnotationRepository annotationRepository;

  SheetMusicBloc({
    required this.renderPort,
    required this.annotationRepository,
  }) : super(const SheetMusicState.initial()) {
    on<SheetMusicEvent>((event, emit) async {
      await event.map(
        loadFileContent: (e) async {
          emit(const SheetMusicState.loading());
          try {
            final rendered = await renderPort.renderSheet(e.rawData);
            if (rendered == null) {
              emit(const SheetMusicState.error('Failed to parse sheet music data'));
              return;
            }
            final annotations = await annotationRepository.getAnnotationsForSheet(e.sheetId);

            emit(SheetMusicState.viewing(
              sheetId: e.sheetId,
              pagesSvgContent: rendered.pages,
              currentPage: 1,
              totalPages: rendered.totalPages,
              annotations: annotations,
            ));
          } catch (error) {
            emit(const SheetMusicState.error('Failed to parse sheet music data'));
          }
        },
        changePage: (e) async {
          await state.mapOrNull(
            viewing: (viewingState) async {
              if (e.page < 1 || e.page > viewingState.totalPages) return;
              if (e.page == viewingState.currentPage) return;
              
              emit(viewingState.copyWith(
                currentPage: e.page,
              ));
            },
          );
        },
      );
    });
  }
}
