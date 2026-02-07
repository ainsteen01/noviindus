

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/patient_model/patient_model.dart';
import '../../repository/patient_repository/patient_repository.dart';
part 'patient_state.dart';
part 'patient_event.dart';

class PatientBloc extends Bloc<PatientEvent, PatientState>{
  final PatientRepository patientRepository;
  PatientBloc(this.patientRepository):super(PatientInitalState()){
    on<FetchPatientEvent>((event , emit) async {

        emit(PatientLoaderState());
        final data = await patientRepository.fetPatientList(event.token);
        if(data is PatientDataList){
          emit(PatientSuccessState(data));
        }else if ( data is PatientDataFail){
          emit(PatientFailState(data));
        }

    });
  }
}