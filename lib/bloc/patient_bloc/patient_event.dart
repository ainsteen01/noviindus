
part of 'patient_bloc.dart';

abstract class PatientEvent {}

class FetchPatientEvent extends PatientEvent{
  final String token;
  FetchPatientEvent(this.token);
}
