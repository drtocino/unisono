import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
import 'package:uuid/uuid.dart';

part 'unisono_database.g.dart';

// Tables

class Users extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get email => text().unique()();
  TextColumn get displayName => text()();
  TextColumn get avatarUrl => text().nullable()();
  TextColumn get preferredFormat => text().withDefault(const Constant('chord_chart'))();
  IntColumn get preferredFontSize => integer().withDefault(const Constant(18))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class Songs extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get title => text()();
  TextColumn get artist => text().nullable()();
  TextColumn get key => text().nullable()();
  IntColumn get tempo => integer().nullable()();
  TextColumn get timeSignature => text().nullable()();
  TextColumn get tags => text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get ownerType => text()(); // 'user' or 'group'
  TextColumn get ownerId => text()();
  TextColumn get linkedSongId => text().nullable().references(Songs, #id)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

class SongFormats extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get songId => text().references(Songs, #id)();
  TextColumn get formatType => text()(); // 'chord_chart', 'lyrics', 'sheet_music'
  TextColumn get content => text()();
  TextColumn get contentType => text()();
  TextColumn get filePath => text().nullable()();
  IntColumn get fileSizeBytes => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
  
  @override
  List<String> get customConstraints => [
    'UNIQUE (song_id, format_type)'
  ];
}

class Annotations extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get songFormatId => text().references(SongFormats, #id)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get annotationType => text()(); // 'text', 'freehand'
  TextColumn get content => text()();
  RealColumn get positionX => real()();
  RealColumn get positionY => real()();
  IntColumn get pageNumber => integer().withDefault(const Constant(1))();
  TextColumn get color => text().withDefault(const Constant('#FF0000'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

class Groups extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get name => text()();
  TextColumn get inviteCode => text().unique()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

class GroupMembers extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get groupId => text().references(Groups, #id)();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get role => text()(); // 'owner', 'editor', 'viewer'
  DateTimeColumn get joinedAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE (group_id, user_id)'
  ];
}

class Playlists extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get groupId => text().references(Groups, #id)();
  TextColumn get name => text()();
  DateTimeColumn get serviceDate => dateTime().nullable()();
  TextColumn get serviceType => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isLocked => boolean().withDefault(const Constant(false))();
  TextColumn get lockedBy => text().nullable().references(Users, #id)();
  DateTimeColumn get lockedAt => dateTime().nullable()();
  TextColumn get createdBy => text().references(Users, #id)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

class PlaylistItems extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get playlistId => text().references(Playlists, #id)();
  TextColumn get songId => text().references(Songs, #id)();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE (playlist_id, song_id)'
  ];
}

class PersonalCollections extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class PersonalCollectionItems extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get collectionId => text().references(PersonalCollections, #id)();
  TextColumn get songId => text().references(Songs, #id)();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE (collection_id, song_id)'
  ];
}

class UserPreferences extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get groupId => text().nullable().references(Groups, #id)();
  TextColumn get preferredFormat => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE (user_id, group_id)'
  ];
}

class SongPreferences extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get songFormatId => text().references(SongFormats, #id)();
  RealColumn get zoomLevel => real().withDefault(const Constant(1.0))();
  BoolColumn get isSplitViewEnabled => boolean().withDefault(const Constant(false))();
  RealColumn get splitViewSecondaryZoom => real().withDefault(const Constant(1.0))();
  TextColumn get viewMode => text().withDefault(const Constant('full'))();
  BoolColumn get useNashvilleNumbers => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
  
  @override
  List<String> get customConstraints => [
    'UNIQUE (song_format_id)'
  ];
}

class OutboxEntries extends Table {
  TextColumn get operationId => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get fieldName => text().nullable()();
  TextColumn get oldValue => text().nullable()();
  TextColumn get newValue => text().nullable()();
  TextColumn get operationType => text()();
  TextColumn get hlcTimestamp => text()();
  TextColumn get userId => text().references(Users, #id)();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {operationId};
}

class Conflicts extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get fieldName => text()();
  TextColumn get localValue => text()();
  TextColumn get remoteValue => text()();
  TextColumn get localHlc => text()();
  TextColumn get remoteHlc => text()();
  TextColumn get localUserId => text()();
  TextColumn get remoteUserId => text()();
  TextColumn get resolution => text().nullable()();
  TextColumn get resolvedValue => text().nullable()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SyncCheckpoints extends Table {
  TextColumn get id => text().clientDefault(() => uuid())();
  TextColumn get entityType => text()();
  TextColumn get groupId => text().nullable()();
  DateTimeColumn get lastSyncAt => dateTime()();
  TextColumn get lastServerTimestamp => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Database Connection

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'unisono.sqlite'));

    // Use temp dir for SQLite's own temp files (avoids permission issues on Android)
    final cachebase = (await getTemporaryDirectory()).path;
    sqlite3.tempDirectory = cachebase;

    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(tables: [
  Users, Songs, SongFormats, Annotations, Groups, GroupMembers, 
  Playlists, PlaylistItems, PersonalCollections, PersonalCollectionItems,
  UserPreferences, SongPreferences, OutboxEntries, Conflicts, SyncCheckpoints
])
class UnisonoDatabase extends _$UnisonoDatabase {
  UnisonoDatabase() : super(_openConnection());
  UnisonoDatabase.forTesting(DatabaseConnection connection) : super(connection);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.createTable(songPreferences);
        }
      },
    );
  }

  // DAO methods for SongPreferences
  Future<SongPreference> getSongPreferences(String songFormatId) async {
    final query = select(songPreferences)..where((t) => t.songFormatId.equals(songFormatId));
    final result = await query.getSingleOrNull();
    if (result != null) return result;
    
    // Create default
    final defaultPrefs = SongPreferencesCompanion.insert(
      songFormatId: songFormatId,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await into(songPreferences).insert(defaultPrefs);
    return (select(songPreferences)..where((t) => t.songFormatId.equals(songFormatId))).getSingle();
  }

  Future<void> updateSongPreference(SongPreference prefs) async {
    await update(songPreferences).replace(prefs.copyWith(updatedAt: DateTime.now()));
  }
}

String uuid() {
  return const Uuid().v4();
}
