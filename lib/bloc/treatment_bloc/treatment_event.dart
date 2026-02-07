part of 'treatment_bloc.dart';

abstract class TreatmentEvent {}

class TreatmentFetchEvent extends TreatmentEvent{
  final String token;
  TreatmentFetchEvent(this.token);
}

class ToggleTreatment extends TreatmentEvent {
  final int treatmentId;
  ToggleTreatment(this.treatmentId);
}