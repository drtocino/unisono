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

import '../core/auth/adapters/supabase_auth_adapter.dart' as _i915;
import '../core/auth/ports/auth_port.dart' as _i230;
import '../core/storage/database_adapter.dart' as _i313;
import '../core/storage/unisono_database.dart' as _i468;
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
import '../features/songbook/domain/usecases/create_song.dart' as _i937;
import '../features/songbook/domain/usecases/search_songs.dart' as _i59;
import '../features/songbook/presentation/bloc/songbook_bloc.dart' as _i514;
import 'modules/core_module.dart' as _i134;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    gh.lazySingleton<_i454.SupabaseClient>(() => coreModule.supabaseClient);
    gh.lazySingleton<_i468.UnisonoDatabase>(() => coreModule.database);
    gh.lazySingleton<_i706.Uuid>(() => coreModule.uuid);
    gh.lazySingleton<_i844.SongRemoteDataSource>(
      () => _i844.SongRemoteDataSourceImpl(),
    );
    gh.lazySingleton<_i518.SongLocalDataSource>(
      () => _i605.DriftSongLocalDataSource(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i313.DatabaseAdapter>(
      () => _i313.DatabaseAdapter(gh<_i468.UnisonoDatabase>()),
    );
    gh.factory<_i230.AuthPort>(
      () => _i915.SupabaseAuthAdapter(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i1028.SongRepository>(
      () => _i1030.SongRepositoryImpl(
        localDataSource: gh<_i518.SongLocalDataSource>(),
        remoteDataSource: gh<_i844.SongRemoteDataSource>(),
        uuid: gh<_i706.Uuid>(),
      ),
    );
    gh.factory<_i937.CreateSong>(
      () => _i937.CreateSong(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i59.SearchSongs>(
      () => _i59.SearchSongs(gh<_i1028.SongRepository>()),
    );
    gh.factory<_i514.SongbookBloc>(
      () => _i514.SongbookBloc(
        createSong: gh<_i937.CreateSong>(),
        searchSongs: gh<_i59.SearchSongs>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i134.CoreModule {}
