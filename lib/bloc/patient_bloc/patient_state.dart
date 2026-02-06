

part of 'patient_bloc.dart';


abstract class PatientState {}

class PatientInitalState extends PatientState{}

class PatientLoaderState extends PatientState{}

class PatientSuccessState extends PatientState{
  final PatientDataList patientDataList;
  PatientSuccessState(this.patientDataList);
}

class PatientFailState extends PatientState{
  final PatientDataFail patientDataFail;
  PatientFailState(this.patientDataFail);
}