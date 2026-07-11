import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/groups/domain/repositories/group_repository.dart';
import 'package:unisono/features/groups/domain/usecases/create_group.dart';
import 'package:unisono/features/groups/domain/usecases/join_group.dart';
import 'package:unisono/features/groups/domain/usecases/update_member_role.dart';
import 'groups_event.dart';
import 'groups_state.dart';

@injectable
class GroupsBloc extends Bloc<GroupsEvent, GroupsState> {
  final GroupRepository repository;
  final CreateGroup createGroupUseCase;
  final JoinGroup joinGroupUseCase;
  final UpdateMemberRole updateMemberRoleUseCase;

  GroupsBloc(
    this.repository,
    this.createGroupUseCase,
    this.joinGroupUseCase,
    this.updateMemberRoleUseCase,
  ) : super(const GroupsState()) {
    on<LoadMyGroups>(_onLoadMyGroups);
    on<CreateGroupEvent>(_onCreateGroup);
    on<JoinGroupEvent>(_onJoinGroup);
    on<SelectGroupEvent>(_onSelectGroup);
    on<UpdateMemberRoleEvent>(_onUpdateMemberRole);
  }

  Future<void> _onLoadMyGroups(LoadMyGroups event, Emitter<GroupsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    final result = await repository.getMyGroups();
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) => emit(state.copyWith(isLoading: false, myGroups: r)),
    );
  }

  Future<void> _onCreateGroup(CreateGroupEvent event, Emitter<GroupsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    final result = await createGroupUseCase(event.name);
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) {
        emit(state.copyWith(
          isLoading: false, 
          successMessage: 'Group created successfully!',
          myGroups: [...state.myGroups, r],
        ));
        add(SelectGroupEvent(r.id));
      },
    );
  }

  Future<void> _onJoinGroup(JoinGroupEvent event, Emitter<GroupsState> emit) async {
    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    final result = await joinGroupUseCase(event.joinCode);
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) {
        emit(state.copyWith(
          isLoading: false, 
          successMessage: 'Joined group successfully!',
          myGroups: [...state.myGroups, r],
        ));
        add(SelectGroupEvent(r.id));
      },
    );
  }

  Future<void> _onSelectGroup(SelectGroupEvent event, Emitter<GroupsState> emit) async {
    final group = state.myGroups.cast().firstWhere((g) => g.id == event.groupId, orElse: () => null);
    if (group == null) return;

    emit(state.copyWith(isLoading: true, error: null, selectedGroup: group));
    
    final membersResult = await repository.getGroupMembers(group.id);
    membersResult.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) => emit(state.copyWith(isLoading: false, selectedGroupMembers: r)),
    );
  }

  Future<void> _onUpdateMemberRole(UpdateMemberRoleEvent event, Emitter<GroupsState> emit) async {
    if (state.selectedGroup == null) return;

    emit(state.copyWith(isLoading: true, error: null, successMessage: null));
    final result = await updateMemberRoleUseCase(state.selectedGroup!.id, event.targetUserId, event.newRole);
    result.fold(
      (l) => emit(state.copyWith(isLoading: false, error: l)),
      (r) {
        // Optimistic UI update
        final updatedMembers = state.selectedGroupMembers.map((m) {
          if (m.userId == event.targetUserId) {
            return m.copyWith(role: event.newRole);
          }
          return m;
        }).toList();

        emit(state.copyWith(
          isLoading: false,
          successMessage: 'Role updated successfully!',
          selectedGroupMembers: updatedMembers,
        ));
      },
    );
  }
}
