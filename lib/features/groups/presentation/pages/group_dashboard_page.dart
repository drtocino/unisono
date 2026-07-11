import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:unisono/features/groups/domain/entities/group.dart';
import 'package:unisono/features/groups/domain/entities/group_member.dart';
import 'package:unisono/features/groups/presentation/bloc/groups_bloc.dart';
import 'package:unisono/features/groups/presentation/bloc/groups_event.dart';
import 'package:unisono/features/groups/presentation/bloc/groups_state.dart';

class GroupDashboardPage extends StatefulWidget {
  const GroupDashboardPage({super.key});

  @override
  State<GroupDashboardPage> createState() => _GroupDashboardPageState();
}

class _GroupDashboardPageState extends State<GroupDashboardPage> {
  late GroupsBloc _groupsBloc;

  @override
  void initState() {
    super.initState();
    _groupsBloc = GetIt.I<GroupsBloc>()..add(const LoadMyGroups());
  }

  @override
  void dispose() {
    _groupsBloc.close();
    super.dispose();
  }

  void _showCreateGroupDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create Group'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Group Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                _groupsBloc.add(CreateGroupEvent(name));
                Navigator.pop(context);
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showJoinGroupDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Join Group'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Join Code (6 chars)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final code = controller.text.trim().toUpperCase();
              if (code.isNotEmpty) {
                _groupsBloc.add(JoinGroupEvent(code));
                Navigator.pop(context);
              }
            },
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _groupsBloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Groups'),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: 'Create Group',
              onPressed: _showCreateGroupDialog,
            ),
            IconButton(
              icon: const Icon(Icons.group_add),
              tooltip: 'Join Group',
              onPressed: _showJoinGroupDialog,
            ),
          ],
        ),
        body: BlocConsumer<GroupsBloc, GroupsState>(
          listener: (context, state) {
            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error!), backgroundColor: Colors.red),
              );
            }
            if (state.successMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.successMessage!), backgroundColor: Colors.green),
              );
            }
          },
          builder: (context, state) {
            if (state.isLoading && state.myGroups.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return Row(
              children: [
                // Sidebar: List of groups
                SizedBox(
                  width: 300,
                  child: ListView.builder(
                    itemCount: state.myGroups.length,
                    itemBuilder: (context, index) {
                      final group = state.myGroups[index];
                      final isSelected = state.selectedGroup?.id == group.id;

                      return ListTile(
                        title: Text(group.name),
                        subtitle: Text('Code: ${group.joinCode}'),
                        selected: isSelected,
                        onTap: () {
                          _groupsBloc.add(SelectGroupEvent(group.id));
                        },
                      );
                    },
                  ),
                ),
                
                const VerticalDivider(width: 1),
                
                // Main Area: Group Details & Roster
                Expanded(
                  child: state.selectedGroup == null
                      ? const Center(child: Text('Select a group to view details'))
                      : _buildGroupDetails(state.selectedGroup!, state.selectedGroupMembers),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildGroupDetails(Group group, List<GroupMember> members) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(group.name, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          SelectableText('Join Code: ${group.joinCode}', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          const Text('Members:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(member.userId), // In real app, join with Users table
                  subtitle: Text('Role: ${member.role.name}'),
                  trailing: PopupMenuButton<GroupRole>(
                    onSelected: (role) {
                      _groupsBloc.add(UpdateMemberRoleEvent(member.userId, role));
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: GroupRole.admin, child: Text('Make Admin')),
                      const PopupMenuItem(value: GroupRole.editor, child: Text('Make Editor')),
                      const PopupMenuItem(value: GroupRole.viewer, child: Text('Make Viewer')),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
