import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/guide_repository.dart';
import 'guide_event.dart';
import 'guide_state.dart';

class GuideBloc extends Bloc<GuideEvent, GuideState> {
  final GuideRepository guideRepository;

  GuideBloc({required this.guideRepository}) : super(GuideInitial()) {
    on<LoadGuidesEvent>(_onLoadGuides);
    on<FilterGuidesByTypeEvent>(_onFilterGuidesByType);
  }

  Future<void> _onLoadGuides(
      LoadGuidesEvent event,
      Emitter<GuideState> emit,
      ) async {
    try {
      emit(GuideLoading());
      final guides = await guideRepository.getAllGuides();
      emit(GuideLoaded(guides));
    } catch (e) {
      emit(GuideError('Failed to load guides: $e'));
    }
  }

  Future<void> _onFilterGuidesByType(
      FilterGuidesByTypeEvent event,
      Emitter<GuideState> emit,
      ) async {
    try {
      emit(GuideLoading());
      final guides = await guideRepository.getGuidesByType(event.type);
      emit(GuideLoaded(guides));
    } catch (e) {
      emit(GuideError('Failed to filter guides: $e'));
    }
  }
}