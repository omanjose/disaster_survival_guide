import 'package:equatable/equatable.dart';

abstract class ChecklistEvent extends Equatable {
  const ChecklistEvent();
  @override
  List<Object?> get props => [];
}

class LoadChecklistsEvent extends ChecklistEvent {}

class ToggleChecklistItemEvent extends ChecklistEvent {
  final String checklistId;
  final String itemId;
  const ToggleChecklistItemEvent(this.checklistId, this.itemId);
  @override
  List<Object?> get props => [checklistId, itemId];
}
