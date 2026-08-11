import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'sheet_music_event.dart';
import 'sheet_music_state.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import '../../domain/repositories/annotation_repository.dart';

@injectable
class SheetMusicBloc extends Bloc<SheetMusicEvent, SheetMusicState> {
  final AnnotationRepository annotationRepository;
  final UnisonoDatabase database;

  SheetMusicBloc({
    required this.annotationRepository,
    required this.database,
  }) : super(const SheetMusicState.initial()) {
    on<SheetMusicEvent>((event, emit) async {
      await event.map(
        loadFileContent: (e) async {
          emit(const SheetMusicState.loading());
          try {
            final annotations = await annotationRepository.getAnnotations(e.sheetId);
            final prefs = await database.getSongPreferences(e.sheetId);

            // Temporarily bypassing the renderPort since flutter_notemus will render natively
            emit(SheetMusicState.viewing(
              sheetId: e.sheetId,
              meiData: e.rawData,
              annotations: annotations,
              zoomLevel: prefs.zoomLevel,
              isSplitViewEnabled: prefs.isSplitViewEnabled,
              splitViewSecondaryZoom: prefs.splitViewSecondaryZoom,
            ));
          } catch (error) {
            emit(const SheetMusicState.error('Failed to parse sheet music data'));
          }
        },
        changeZoom: (e) async {
          await state.mapOrNull(
            viewing: (viewingState) async {
              emit(viewingState.copyWith(zoomLevel: e.zoom));
              final prefs = await database.getSongPreferences(viewingState.sheetId);
              await database.updateSongPreference(prefs.copyWith(zoomLevel: e.zoom));
            },
          );
        },
        toggleSplitView: (e) async {
          await state.mapOrNull(
            viewing: (viewingState) async {
              final newValue = !viewingState.isSplitViewEnabled;
              emit(viewingState.copyWith(isSplitViewEnabled: newValue));
              final prefs = await database.getSongPreferences(viewingState.sheetId);
              await database.updateSongPreference(prefs.copyWith(isSplitViewEnabled: newValue));
            },
          );
        },
        changeSecondaryZoom: (e) async {
          await state.mapOrNull(
            viewing: (viewingState) async {
              emit(viewingState.copyWith(splitViewSecondaryZoom: e.zoom));
              final prefs = await database.getSongPreferences(viewingState.sheetId);
              await database.updateSongPreference(prefs.copyWith(splitViewSecondaryZoom: e.zoom));
            },
          );
        },
      );
    });
  }
}
