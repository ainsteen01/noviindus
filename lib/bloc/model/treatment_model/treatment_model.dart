import 'package:noviindus/bloc/model/treatment_model/treatment_success_model.dart';

sealed class TreatmentModel {}

class TreatmentSuccess extends TreatmentModel {
  final TreatmentsSuccessResponse treatmentsSuccessResponse;
  final Set<int> selectedTreatmentIds;

  // Correct constructor - either make both positional or both named
   TreatmentSuccess(
      this.treatmentsSuccessResponse,
      this.selectedTreatmentIds, // Make this positional
      );

  // OR use named parameters:
   TreatmentSuccess.named({
    required this.treatmentsSuccessResponse,
    this.selectedTreatmentIds = const {}, // Default empty set
  });

  // Add copyWith method
  TreatmentSuccess copyWith({
    TreatmentsSuccessResponse? treatmentsSuccessResponse,
    Set<int>? selectedTreatmentIds,
  }) {
    return TreatmentSuccess(
      treatmentsSuccessResponse ?? this.treatmentsSuccessResponse,
      selectedTreatmentIds ?? this.selectedTreatmentIds,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TreatmentSuccess &&
        other.treatmentsSuccessResponse == treatmentsSuccessResponse &&
        other.selectedTreatmentIds == selectedTreatmentIds;
  }

  @override
  int get hashCode =>
      treatmentsSuccessResponse.hashCode ^ selectedTreatmentIds.hashCode;
}

class TreatmentFail extends TreatmentModel{
  final String error;
  TreatmentFail(this.error);
}