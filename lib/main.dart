import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unisono/app/injection.dart';
import 'package:unisono/app/router.dart';
import 'package:unisono/app/theme/unisono_theme.dart';
import 'package:unisono/features/sync/presentation/bloc/sync_status_bloc.dart';
import 'package:unisono/core/sync/presentation/widgets/global_sync_wrapper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UnisonoApp());
}

class UnisonoApp extends StatefulWidget {
  const UnisonoApp({super.key});

  @override
  State<UnisonoApp> createState() => _UnisonoAppState();
}

class _UnisonoAppState extends State<UnisonoApp> {
  late final Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    _initFuture = _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await Supabase.initialize(
        url: 'https://xyzcompany.supabase.co',
        anonKey: 'public-anon-key',
      );
    } catch (_) {
      // Ignore if already initialized
    }
    await configureDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(
              backgroundColor: Colors.black,
              body: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
          );
        }
        if (snapshot.hasError) {
          return MaterialApp(
            home: Scaffold(
              backgroundColor: Colors.black,
              body: Center(
                child: Text(
                  'Initialization Error: \n${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        return BlocProvider(
          create: (_) => getIt<SyncStatusBloc>(),
          child: MaterialApp.router(
            title: 'Unisono',
            theme: UnisonoTheme.lightTheme,
            darkTheme: UnisonoTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: appRouter,
            debugShowCheckedModeBanner: false,
            builder: (context, child) => GlobalSyncWrapper(child: child!),
          ),
        );
      },
    );
  }
}
