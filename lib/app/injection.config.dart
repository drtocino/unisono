// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;
import 'package:uuid/uuid.dart' as _i706;
import 'package:verovio_flutter/verovio_flutter.dart' as _i573;

import '../core/auth/adapters/supabase_auth_adapter.dart' as _i915;
import '../core/auth/ports/auth_port.dart' as _i230;
import '../core/services/file_import_service.dart' as _i474;
import '../core/storage/database_adapter.dart' as _i313;
import '../core/storage/outbox_logger.dart' as _i854;
import '../core/storage/unisono_database.dart' as _i468;
import '../core/sync/engine/sync_engine.dart' as _i828;
import '../features/chord_chart/data/engines/chord_mark_parser.dart' as _i1067;
import '../features/chord_chart/data/engines/chord_transposer.dart' as _i411;
import '../features/chord_chart/domain/usecases/parse_chord_mark.dart' as _i790;
import '../features/chord_chart/domain/usecases/save_chart.dart' as _i429;
import '../features/chord_chart/domain/usecases/transpose_chart.dart' as _i155;
import '../features/chord_chart/presentation/bloc/chord_chart_bloc.dart'
    as _i671;
import '../features/groups/data/datasources/group_local_data_source.dart'
    as _i16;
import '../features/groups/data/datasources/group_local_data_source_impl.dart'
    as _i279;
import '../features/groups/data/repositories/group_repository_impl.dart'
    as _i868;
import '../features/groups/domain/repositories/group_repository.dart' as _i1048;
import '../features/groups/domain/usecases/create_group.dart' as _i812;
import '../features/groups/domain/usecases/join_group.dart' as _i902;
import '../features/groups/domain/usecases/update_member_role.dart' as _i573;
import '../features/groups/presentation/bloc/groups_bloc.dart' as _i350;
import '../features/import/data/parsers/openlyric_parser.dart' as _i431;
import '../features/import/data/parsers/propresenter_parser.dart' as _i1026;
import '../features/lyrics/data/engines/lyric_parser.dart' as _i133;
import '../features/lyrics/domain/usecases/auto_save_lyrics.dart' as _i618;
import '../features/lyrics/domain/usecases/parse_lyrics.dart' as _i479;
import '../features/lyrics/presentation/bloc/lyric_bloc.dart' as _i591;
import '../features/performance/domain/usecases/configure_auto_scroll.dart'
    as _i138;
import '../features/performance/domain/usecases/start_performance.dart' as _i98;
import '../features/performance/presentation/bloc/performance_bloc.dart'
    as _i373;
import '../features/playlists/data/datasources/playlist_local_data_source.dart'
    as _i1026;
import '../features/playlists/data/datasources/playlist_local_data_source_impl.dart'
    as _i254;
import '../features/playlists/data/repositories/playlist_repository_impl.dart'
    as _i964;
import '../features/playlists/domain/repositories/playlist_repository.dart'
    as _i835;
import '../features/playlists/domain/usecases/add_song_to_playlist.dart'
    as _i541;
import '../features/playlists/domain/usecases/create_playlist.dart' as _i144;
import '../features/playlists/domain/usecases/lock_playlist.dart' as _i793;
import '../features/playlists/domain/usecases/reorder_playlist.dart' as _i1049;
import '../features/playlists/presentation/bloc/playlists_bloc.dart' as _i67;
import '../features/sheet_music/data/engines/verovio_render_adapter.dart'
    as _i200;
import '../features/sheet_music/data/repositories/annotation_repository_impl.dart'
    as _i397;
import '../features/sheet_music/domain/repositories/sheet_music_ports.dart'
    as _i257;
import '../features/sheet_music/presentation/bloc/sheet_music_bloc.dart'
    as _i999;
import '../features/song_linking/data/datasources/linking_local_data_source.dart'
    as _i505;
import '../features/song_linking/data/datasources/linking_local_data_source_impl.dart'
    as _i241;
import '../features/song_linking/data/repositories/linking_repository_impl.dart'
    as _i178;
import '../features/song_linking/domain/repositories/linking_repository.dart'
    as _i868;
import '../features/song_linking/domain/usecases/link_formats.dart' as _i658;
import '../features/song_linking/domain/usecases/propagate_format_edits.dart'
    as _i781;
import '../features/songbook/data/datasources/drift_song_local_data_source.dart'
    as _i605;
import '../features/songbook/data/datasources/song_local_data_source.dart'
    as _i518;
import '../features/songbook/data/datasources/song_remote_data_source.dart'
    as _i844;
import '../features/songbook/data/repositories/song_repository_impl.dart'
    as _i1030;
import '../features/songbook/domain/repositories/song_repository.dart'
    as _i1028;
import '../features/songbook/domain/usecases/create_collection.dart' as _i697;
import '../features/songbook/domain/usecases/create_song.dart' as _i937;
import '../features/songbook/domain/usecases/delete_song.dart' as _i530;
import '../features/songbook/domain/usecases/get_collections.dart' as _i1041;
import '../features/songbook/domain/usecases/search_songs.dart' as _i59;
import '../features/songbook/domain/usecases/update_collection.dart' as _i494;
import '../features/songbook/presentation/bloc/songbook_bloc.dart' as _i514;
import '../features/sync/data/repositories/supabase_sync_adapter.dart' as _i495;
import '../features/sync/domain/repositories/sync_repository.dart' as _i496;
import '../features/sync/domain/usecases/resolve_conflict.dart' as _i916;
import '../features/sync/domain/usecases/sync_pull.dart' as _i869;
import '../features/sync/domain/usecases/sync_push.dart' as _i151;
import '../features/sync/presentation/bloc/sync_status_bloc.dart' as _i423;
import 'modules/core_module.dart' as _i134;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    gh.factory<_i1067.ChordMarkParser>(() => _i1067.ChordMarkParser());
    gh.factory<_i411.ChordTransposer>(() => _i411.ChordTransposer());
    gh.factory<_i431.OpenLyricParser>(() => _i431.OpenLyricParser());
    gh.factory<_i1026.ProPresenterParser>(() => _i1026.ProPresenterParser());
    gh.factory<_i133.LyricParser>(() => _i133.LyricParser());
    gh.factory<_i138.ConfigureAutoScroll>(() => _i138.ConfigureAutoScroll());
    gh.factory<_i98.StartPerformance>(() => _i98.StartPerformance());
    await gh.singletonAsync<_i573.VerovioAsyncService>(
      () => coreModule.verovioAsyncService,
      preResolve: true,
    );
    gh.lazySingleton<_i454.SupabaseClient>(() => coreModule.supabaseClient);
    gh.lazySingleton<_i468.UnisonoDatabase>(() => coreModule.database);
    gh.lazySingleton<_i706.Uuid>(() => coreModule.uuid);
    gh.lazySingleton<_i496.SyncPort>(
      () => _i495.SupabaseSyncAdapter(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i844.SongRemoteDataSource>(
      () => _i844.SongRemoteDataSourceImpl(),
    );
    gh.factory<_i16.GroupLocalDataSource>(
      () => _i279.GroupLocalDataSourceImpl(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i155.TransposeChart>(
      () => _i155.TransposeChart(gh<_i411.ChordTransposer>()),
    );
    gh.factory<_i257.AnnotationRepository>(
      () => _i397.AnnotationRepositoryImpl(),
    );
    gh.factory<_i373.PerformanceBloc>(
      () => _i373.PerformanceBloc(
        gh<_i98.StartPerformance>(),
        gh<_i138.ConfigureAutoScroll>(),
      ),
    );
    gh.factory<_i1026.PlaylistLocalDataSource>(
      () => _i254.PlaylistLocalDataSourceImpl(gh<_i468.UnisonoDatabase>()),
    );
    gh.lazySingleton<_i474.FileImportService>(
      () => _i474.FileImportService(
        proPresenterParser: gh<_i1026.ProPresenterParser>(),
        openLyricParser: gh<_i431.OpenLyricParser>(),
      ),
    );
    gh.factory<_i916.ResolveConflict>(
      () => _i916.ResolveConflict(gh<_i496.SyncPort>()),
    );
    gh.factory<_i869.SyncPull>(() => _i869.SyncPull(gh<_i496.SyncPort>()));
    gh.factory<_i151.SyncPush>(() => _i151.SyncPush(gh<_i496.SyncPort>()));
    gh.factory<_i257.SheetMusicRenderPort>(
      () => _i200.VerovioRenderAdapter(gh<_i573.VerovioAsyncService>()),
    );
    gh.lazySingleton<_i518.SongLocalDataSource>(
      () => _i605.DriftSongLocalDataSource(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i790.ParseChordMark>(
      () => _i790.ParseChordMark(gh<_i1067.ChordMarkParser>()),
    );
    gh.factory<_i313.DatabaseAdapter>(
      () => _i313.DatabaseAdapter(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i854.OutboxLogger>(
      () => _i854.OutboxLogger(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i479.ParseLyrics>(
      () => _i479.ParseLyrics(gh<_i133.LyricParser>()),
    );
    gh.factory<_i230.AuthPort>(
      () => _i915.SupabaseAuthAdapter(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i505.LinkingLocalDataSource>(
      () => _i241.LinkingLocalDataSourceImpl(gh<_i468.UnisonoDatabase>()),
    );
    gh.lazySingleton<_i828.SyncEngine>(
      () => _i828.SyncEngine(
        syncPush: gh<_i151.SyncPush>(),
        syncPull: gh<_i869.SyncPull>(),
        resolveConflict: gh<_i916.ResolveConflict>(),
      ),
    );
    gh.lazySingleton<_i868.LinkingRepository>(
      () => _i178.LinkingRepositoryImpl(gh<_i505.LinkingLocalDataSource>()),
    );
    gh.factory<_i423.SyncStatusBloc>(
      () => _i423.SyncStatusBloc(gh<_i828.SyncEngine>()),
    );
    gh.factory<_i999.SheetMusicBloc>(
      () => _i999.SheetMusicBloc(
        renderPort: gh<_i257.SheetMusicRenderPort>(),
        annotationRepository: gh<_i257.AnnotationRepository>(),
      ),
    );
    gh.factory<_i658.LinkFormats>(
      () => _i658.LinkFormats(gh<_i868.LinkingRepository>()),
    );
    gh.factory<_i781.PropagateFormatEdits>(
      () => _i781.PropagateFormatEdits(gh<_i868.LinkingRepository>()),
    );
    gh.lazySingleton<_i1028.SongRepository>(
      () => _i1030.SongRepositoryImpl(
        localDataSource: gh<_i518.SongLocalDataSource>(),
        remoteDataSource: gh<_i844.SongRemoteDataSource>(),
        uuid: gh<_i706.Uuid>(),
      ),
    );
    gh.factory<_i835.PlaylistRepository>(
      () => _i964.PlaylistRepositoryImpl(
        gh<_i1026.PlaylistLocalDataSource>(),
        gh<_i230.AuthPort>(),
      ),
    );
    gh.factory<_i541.AddSongToPlaylist>(
      () => _i541.AddSongToPlaylist(gh<_i835.PlaylistRepository>()),
    );
    gh.factory<_i144.CreatePlaylist>(
      () => _i144.CreatePlaylist(gh<_i835.PlaylistRepository>()),
    );
    gh.factory<_i793.LockPlaylist>(
      () => _i793.LockPlaylist(gh<_i835.PlaylistRepository>()),
    );
    gh.factory<_i1049.ReorderPlaylist>(
      () => _i1049.ReorderPlaylist(gh<_i835.PlaylistRepository>()),
    );
    gh.factory<_i1048.GroupRepository>(
      () => _i868.GroupRepositoryImpl(
        gh<_i16.GroupLocalDataSource>(),
        gh<_i230.AuthPort>(),
      ),
    );
    gh.factory<_i429.SaveChart>(
      () => _i429.SaveChart(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i697.CreateCollection>(
      () => _i697.CreateCollection(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i937.CreateSong>(
      () => _i937.CreateSong(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i530.DeleteSong>(
      () => _i530.DeleteSong(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i1041.GetCollections>(
      () => _i1041.GetCollections(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i59.SearchSongs>(
      () => _i59.SearchSongs(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i494.UpdateCollection>(
      () => _i494.UpdateCollection(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i618.AutoSaveLyrics>(
      () => _i618.AutoSaveLyrics(
        gh<_i1028.SongRepository>(),
        gh<_i781.PropagateFormatEdits>(),
      ),
    );
    gh.factory<_i812.CreateGroup>(
      () => _i812.CreateGroup(gh<_i1048.GroupRepository>()),
    );
    gh.factory<_i902.JoinGroup>(
      () => _i902.JoinGroup(gh<_i1048.GroupRepository>()),
    );
    gh.factory<_i573.UpdateMemberRole>(
      () => _i573.UpdateMemberRole(gh<_i1048.GroupRepository>()),
    );
    gh.factory<_i671.ChordChartBloc>(
      () => _i671.ChordChartBloc(
        gh<_i790.ParseChordMark>(),
        gh<_i155.TransposeChart>(),
        gh<_i429.SaveChart>(),
      ),
    );
    gh.factory<_i514.SongbookBloc>(
      () => _i514.SongbookBloc(
        createSong: gh<_i937.CreateSong>(),
        searchSongs: gh<_i59.SearchSongs>(),
        getCollections: gh<_i1041.GetCollections>(),
        createCollection: gh<_i697.CreateCollection>(),
        updateCollection: gh<_i494.UpdateCollection>(),
        deleteSong: gh<_i530.DeleteSong>(),
      ),
    );
    gh.factory<_i350.GroupsBloc>(
      () => _i350.GroupsBloc(
        gh<_i1048.GroupRepository>(),
        gh<_i812.CreateGroup>(),
        gh<_i902.JoinGroup>(),
        gh<_i573.UpdateMemberRole>(),
      ),
    );
    gh.factory<_i591.LyricBloc>(
      () => _i591.LyricBloc(
        autoSaveLyrics: gh<_i618.AutoSaveLyrics>(),
        parseLyrics: gh<_i479.ParseLyrics>(),
      ),
    );
    gh.factory<_i67.PlaylistsBloc>(
      () => _i67.PlaylistsBloc(
        gh<_i835.PlaylistRepository>(),
        gh<_i1028.SongRepository>(),
        gh<_i144.CreatePlaylist>(),
        gh<_i541.AddSongToPlaylist>(),
        gh<_i1049.ReorderPlaylist>(),
        gh<_i793.LockPlaylist>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i134.CoreModule {}
