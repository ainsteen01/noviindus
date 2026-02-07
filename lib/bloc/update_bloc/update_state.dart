part of 'update_bloc.dart';

abstract class UpdateState {}

class PatientUpdateInitialState extends UpdateState {}

class PatientUpdateLoaderState extends UpdateState {}

class PatientUpdateSuccessState extends UpdateState {
  final PatientUpdateSuccess patientDataList;
  PatientUpdateSuccessState(this.patientDataList);
}

class PatientUpdateFailsState extends UpdateState {
  final PatientUpdateFail failModel;
  PatientUpdateFailsState(this.failModel);
}

class PatientUpdateFieldErrorState extends UpdateState {
  final String error;
  PatientUpdateFieldErrorState(this.error);
}
