import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/checklist_repository.dart';
import 'checklist_event.dart';
import 'checklist_state.dart';

class ChecklistBloc extends Bloc<ChecklistEvent, ChecklistState> {
  final ChecklistRepository checklistRepository;

  ChecklistBloc({required this.checklistRepository}) : super(ChecklistInitial()) {
    on<LoadChecklistsEvent>(_onLoadChecklists);
    on<ToggleChecklistItemEvent>(_onToggleChecklistItem);
  }

  Future<void> _onLoadChecklists(LoadChecklistsEvent event, Emitter<ChecklistState> emit) async {
    try {
      emit(ChecklistLoading());
      final checklists = await checklistRepository.getAllChecklists();
      emit(ChecklistLoaded(checklists));
    } catch (e) {
      emit(ChecklistError('Failed to load checklists: $e'));
    }
  }

  Future<void> _onToggleChecklistItem(ToggleChecklistItemEvent event, Emitter<ChecklistState> emit) async {
    try {
      await checklistRepository.toggleItem(event.checklistId, event.itemId);
      add(LoadChecklistsEvent());
    } catch (e) {
      emit(ChecklistError('Failed to toggle item: $e'));
    }
  }
}