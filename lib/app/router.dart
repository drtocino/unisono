import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:unisono/features/songbook/presentation/pages/library_page.dart';
import 'package:unisono/features/songbook/presentation/pages/song_detail_page.dart';
import 'package:unisono/features/songbook/presentation/pages/create_song_page.dart';
import 'package:unisono/features/songbook/presentation/bloc/songbook_bloc.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/performance/presentation/pages/performance_page.dart';
import 'package:unisono/app/injection.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/library',
  routes: [
    GoRoute(
      path: '/library',
      builder: (context, state) => BlocProvider.value(
        value: getIt<SongbookBloc>(),
        child: const LibraryPage(),
      ),
    ),
    GoRoute(
      path: '/create',
      builder: (context, state) => BlocProvider.value(
        value: getIt<SongbookBloc>(),
        child: const CreateSongPage(),
      ),
    ),
    GoRoute(
      path: '/song/:id',
      builder: (context, state) => SongDetailPage(
        songId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/performance',
      builder: (context, state) {
        final setlist = state.extra as List<Song>? ?? [];
        return PerformancePage(setlist: setlist);
      },
    ),
  ],
);
