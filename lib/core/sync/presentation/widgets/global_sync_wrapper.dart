import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unisono/features/sync/presentation/bloc/sync_status_bloc.dart';
import 'package:unisono/features/sync/presentation/widgets/conflict_resolution_sheet.dart';

class GlobalSyncWrapper extends StatelessWidget {
  final Widget child;

  const GlobalSyncWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SyncStatusBloc, SyncStatusState>(
      listenWhen: (previous, current) =>
          previous.pendingConflict != current.pendingConflict &&
          current.pendingConflict != null,
      listener: (context, state) {
        if (state.pendingConflict != null) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            isDismissible: false,
            enableDrag: false,
            builder: (bottomSheetContext) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
                ),
                child: ConflictResolutionSheet(
                  conflict: state.pendingConflict!,
                  onResolve: (resolution, {manualValue}) {
                    Navigator.pop(bottomSheetContext);
                    // Dispatch a resolved event (to be implemented if fully fleshed out)
                    // context.read<SyncStatusBloc>().add(SyncStatusEvent.conflictResolved(state.pendingConflict!, resolution));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Conflict resolved: $resolution')),
                    );
                  },
                ),
              );
            },
          );
        }
      },
      child: child,
    );
  }
}
