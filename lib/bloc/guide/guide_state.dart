import 'package:equatable/equatable.dart';
import '../../../data/models/disaster_guide_model.dart';

abstract class GuideState extends Equatable {
  const GuideState();

  @override
  List<Object?> get props => [];
}

class GuideInitial extends GuideState {}

class GuideLoading extends GuideState {}

class GuideLoaded extends GuideState {
  final List<DisasterGuideModel> guides;

  const GuideLoaded(this.guides);

  @override
  List<Object?> get props => [guides];
}

class GuideError extends GuideState {
  final String message;

  const GuideError(this.message);

  @override
  List<Object?> get props => [message];
}
