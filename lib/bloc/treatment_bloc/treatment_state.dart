

part of 'treatment_bloc.dart';

abstract class TreatmentState {}

class TreatmentInitialState extends TreatmentState{

}

class TreatmentLoaderState extends TreatmentState{}

class TreatmentSuccessState extends TreatmentState{
  final TreatmentSuccess treatmentSuccess;
  TreatmentSuccessState(this.treatmentSuccess);
}

class TreatmentFailState extends TreatmentState{
  final TreatmentFail treatmentFail;
  TreatmentFailState(this.treatmentFail);
}