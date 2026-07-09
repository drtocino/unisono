import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:uuid/uuid.dart';

@module
abstract class CoreModule {
  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;

  @lazySingleton
  UnisonoDatabase get database => UnisonoDatabase();

  @lazySingleton
  Uuid get uuid => const Uuid();
}
