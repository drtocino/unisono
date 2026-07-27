import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:uuid/uuid.dart';
import 'package:verovio_flutter/verovio_flutter.dart';

@module
abstract class CoreModule {
  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;

  @lazySingleton
  UnisonoDatabase get database => UnisonoDatabase();

  @lazySingleton
  Uuid get uuid => const Uuid();

  @preResolve
  @singleton
  Future<VerovioAsyncService> get verovioAsyncService async {
    final resourcePath = await VerovioResourceManager.ensureVerovioAssetsReady();
    return VerovioAsyncService.spawn(resourcePath: resourcePath);
  }
}
