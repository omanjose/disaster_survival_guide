import 'package:equatable/equatable.dart';
import '../../../core/constants/disaster_types.dart';

abstract class GuideEvent extends Equatable {
  const GuideEvent();

  @override
  List<Object?> get props => [];
}

class LoadGuidesEvent extends GuideEvent {}

class FilterGuidesByTypeEvent extends GuideEvent {
  final DisasterType type;

  const FilterGuidesByTypeEvent(this.type);

  @override
  List<Object?> get props => [type];
}
