import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_bloc.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_event.dart';
import 'package:unisono/features/playlists/presentation/bloc/playlists_state.dart';
import 'package:unisono/features/playlists/presentation/pages/playlist_detail_page.dart';

class MockPlaylistsBloc extends MockBloc<PlaylistsEvent, PlaylistsState> implements PlaylistsBloc {}
class FakePlaylistsEvent extends Fake implements PlaylistsEvent {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakePlaylistsEvent());
  });

  late MockPlaylistsBloc mockBloc;
  
  final mockPlaylist = Playlist(
    id: 'p1',
    groupId: 'g1',
    name: 'Sunday Service',
    createdBy: 'u1',
    createdAt: DateTime.now(),
    isLocked: false,
  );

  final mockItems = [
    PlaylistItem(id: 'i1', playlistId: 'p1', songId: 's1', sortOrder: 0, createdAt: DateTime.now()),
    PlaylistItem(id: 'i2', playlistId: 'p1', songId: 's2', sortOrder: 1, createdAt: DateTime.now()),
    PlaylistItem(id: 'i3', playlistId: 'p1', songId: 's3', sortOrder: 2, createdAt: DateTime.now()),
  ];
  
  final mockSongs = {
    's1': const Song(id: 's1', title: 'Song One', artist: 'Artist One', ownerType: 'user', ownerId: 'u1'),
    's2': const Song(id: 's2', title: 'Song Two', artist: 'Artist Two', ownerType: 'user', ownerId: 'u1'),
    's3': const Song(id: 's3', title: 'Song Three', artist: 'Artist Three', ownerType: 'user', ownerId: 'u1'),
  };

  setUp(() {
    mockBloc = MockPlaylistsBloc();
    
    when(() => mockBloc.state).thenReturn(PlaylistsState(
      isLoading: false,
      selectedPlaylist: mockPlaylist,
      selectedPlaylistItems: mockItems,
      songsCache: mockSongs,
    ));
  });

  testWidgets('PlaylistDetailPage displays songs and allows reordering', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: PlaylistDetailPage(playlistId: 'p1', bloc: mockBloc),
    ));

    await tester.pumpAndSettle();

    // Verify songs are displayed
    expect(find.text('Song One'), findsOneWidget);
    expect(find.text('Song Two'), findsOneWidget);
    expect(find.text('Song Three'), findsOneWidget);

    // Verify lock toggle exists
    expect(find.byIcon(Icons.lock_open), findsOneWidget);

    // Test drag and drop (ReorderableListView)
    final firstItem = find.text('Song One');
    final thirdItem = find.text('Song Three');

    // Simulate drag from first item to third item
    final dragHandle = find.byIcon(Icons.drag_handle).first;
    final gesture = await tester.startGesture(tester.getCenter(dragHandle));
    await tester.pump(const Duration(milliseconds: 500)); // wait for long press / drag to start
    await gesture.moveBy(const Offset(0, 300));
    await tester.pump(const Duration(milliseconds: 100));
    await gesture.up();
    await tester.pumpAndSettle();

    // Verify ReorderPlaylistEvent was dispatched
    verify(() => mockBloc.add(any(that: isA<ReorderPlaylistEvent>()))).called(greaterThan(0));
  });
}
