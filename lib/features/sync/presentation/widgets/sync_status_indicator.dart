import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unisono/features/sync/presentation/bloc/sync_status_bloc.dart';

class SyncStatusIndicator extends StatelessWidget {
  const SyncStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SyncStatusBloc, SyncStatusState>(
      builder: (context, state) {
        Color statusColor;
        String tooltipMessage;

        switch (state.status) {
          case SyncStateStatus.idle:
          case SyncStateStatus.success:
            statusColor = Colors.green;
            tooltipMessage = 'Synced';
            break;
          case SyncStateStatus.syncing:
            statusColor = Colors.orange;
            tooltipMessage = 'Syncing...';
            break;
          case SyncStateStatus.error:
            statusColor = Colors.red;
            tooltipMessage = 'Sync Error: ${state.lastErrorMessage ?? "Unknown"}';
            break;
        }

        return Tooltip(
          message: tooltipMessage,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
