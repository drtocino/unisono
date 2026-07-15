import 'package:flutter/material.dart';
import 'package:unisono/features/sync/domain/entities/conflict.dart';

class ConflictResolutionSheet extends StatelessWidget {
  final Conflict conflict;
  final Function(String resolution, {String? manualValue}) onResolve;

  const ConflictResolutionSheet({
    super.key,
    required this.conflict,
    required this.onResolve,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sync Conflict Detected', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Text('Field: ${conflict.fieldName} on ${conflict.entityType}'),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text('Local Version', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(conflict.localValue),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => onResolve('local'),
                          child: const Text('Keep Local'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text('Remote Version', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(conflict.remoteValue),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => onResolve('remote'),
                          child: const Text('Keep Remote'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
