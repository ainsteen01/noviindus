import 'package:noviindus/bloc/model/patient_model/patient_model_success.dart';

sealed class PatientModel {}

class PatientDataList extends PatientModel{
  final PatientSuccessModel patientSuccessModel;
   PatientDataList(this.patientSuccessModel);
}

class PatientDataFail extends PatientModel{
  final String error;
  PatientDataFail(this.error);
}

