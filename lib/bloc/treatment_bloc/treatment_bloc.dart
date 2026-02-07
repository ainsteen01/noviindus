import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/treatment_model/treatment_model.dart';
import '../../repository/treatment_repo/treatment_repo.dart';

part 'treatment_event.dart';
part 'treatment_state.dart';

class TreatmentBloc extends Bloc<TreatmentEvent, TreatmentState> {
  final TreatmentRepo treatmentRepo;

  TreatmentBloc(this.treatmentRepo) : super(TreatmentInitialState()) {

    // FETCH
    on<TreatmentFetchEvent>((event, emit) async {
      final data = await treatmentRepo.fetchTreatment(event.token);

      if (data is TreatmentSuccess) {
        // Create a new TreatmentSuccess with empty selected IDs
        emit(TreatmentSuccessState(
          TreatmentSuccess(
            data.treatmentsSuccessResponse, // Keep the API response
            const <int>{}, // Initialize with empty set
          ),
        ));
      } else if (data is TreatmentFail) {
        emit(TreatmentFailState(data));
      }
    });

    // ✅ TOGGLE (THIS WAS MISSING)
    on<ToggleTreatment>((event, emit) {
      final currentState = state;

      if (currentState is TreatmentSuccessState) {
        // IMPORTANT: create new Set
        final updatedIds = Set<int>.from(
          currentState.treatmentSuccess.selectedTreatmentIds,
        );

        if (updatedIds.contains(event.treatmentId)) {
          updatedIds.remove(event.treatmentId);
        } else {
          updatedIds.add(event.treatmentId);
        }

        emit(
          TreatmentSuccessState(
            TreatmentSuccess(
              currentState
                  .treatmentSuccess.treatmentsSuccessResponse,
              updatedIds,
            ),
          ),
        );
      }
    });
  }
}
