import 'package:equatable/equatable.dart';
import '../../data/models/check_list_model.dart';

abstract class ChecklistState extends Equatable {
  const ChecklistState();
  @override
  List<Object?> get props => [];
}

class ChecklistInitial extends ChecklistState {}
class ChecklistLoading extends ChecklistState {}

class ChecklistLoaded extends ChecklistState {
  final List<ChecklistModel> checklists;
  const ChecklistLoaded(this.checklists);
  @override
  List<Object?> get props => [checklists];
}

class ChecklistError extends ChecklistState {
  final String message;
  const ChecklistError(this.message);
  @override
  List<Object?> get props => [message];
}