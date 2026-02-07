import 'package:noviindus/bloc/model/pasient_update_model/patient_update_success.dart';

sealed class PatientUpdateModel {}

class PatientUpdateSuccess extends PatientUpdateModel{
  final PatientUpdate patientUpdate;
  PatientUpdateSuccess(this.patientUpdate);
}

class PatientUpdateFail extends PatientUpdateModel{
  final String error;
  PatientUpdateFail(this.error);
}