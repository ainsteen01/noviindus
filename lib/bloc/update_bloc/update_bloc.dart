
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noviindus/repository/update_patient_repo/update_patient_repo.dart';

import '../../model/pasient_update_model/patient_update_model.dart';
part 'update_state.dart';
part 'update_event.dart';
class UpdateBloc extends Bloc<UpdateEvent, UpdateState> {
  final UserUpdateRepository updateRepository;

  UpdateBloc(this.updateRepository) : super(PatientUpdateInitialState()) {

    on<PatientUpdateEvent>((event, emit) async {

      // 🔹 NAME
      if (event.name.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Name is required"));
        return;
      }

      // 🔹 PHONE
      if (event.phone.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Phone is required"));
        return;
      }

      if (event.phone.length < 10) {
        emit(PatientUpdateFieldErrorState("Enter valid phone number"));
        return;
      }

      // 🔹 ADDRESS
      if (event.address.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Address is required"));
        return;
      }

      // 🔹 EXECUTIVE
      if (event.executive.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Executive is required"));
        return;
      }

      // 🔹 PAYMENT
      if (event.payment.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Select payment method"));
        return;
      }

      // 🔹 BRANCH
      if (event.branch.trim().isEmpty) {
        emit(PatientUpdateFieldErrorState("Select branch"));
        return;
      }

      // 🔹 DATE & TIME
      // if (event.dateAndTime..isEmpty) {
      //   emit(PatientUpdateFieldErrorState("Select date & time"));
      //   return;
      // }

      // 🔹 AMOUNTS
      if (event.totalAmount <= 0) {
        emit(PatientUpdateFieldErrorState("Total amount must be greater than 0"));
        return;
      }

      if (event.discountAmount < 0) {
        emit(PatientUpdateFieldErrorState("Discount amount cannot be negative"));
        return;
      }

      if (event.advanceAmount < 0) {
        emit(PatientUpdateFieldErrorState("Advance amount cannot be negative"));
        return;
      }

      if (event.balanceAmount < 0) {
        emit(PatientUpdateFieldErrorState("Balance amount cannot be negative"));
        return;
      }

      // 🔹 TREATMENTS
      if (event.male.isEmpty && event.female.isEmpty) {
        emit(PatientUpdateFieldErrorState("Select at least one treatment"));
        return;
      }

      // ✅ ALL GOOD → CALL API
      emit(PatientUpdateLoaderState());

      final data = await updateRepository.updateUser(
        token: event.token,
        name: event.name,
        executive: event.executive,
        payment: event.payment,
        phone: event.phone,
        address: event.address,
        totalAmount: event.totalAmount,
        discountAmount: event.discountAmount,
        advanceAmount: event.advanceAmount,
        balanceAmount: event.balanceAmount,
        dateAndTime: event.dateAndTime,
        branch: event.branch,
        male: event.male,
        female: event.female,
        treatments: event.treatments,
      );

      if (data is PatientUpdateSuccess) {
        emit(PatientUpdateSuccessState(data));
      } else if (data is PatientUpdateFail) {
        emit(PatientUpdateFailsState(data));
      }
    });

  }
}