part of 'update_bloc.dart';
abstract class UpdateEvent {}

class PatientUpdateEvent extends UpdateEvent {
  final String token;
  final String name;
  final String executive;
  final String payment;
  final String phone;
  final String address;
  final double totalAmount;
  final double discountAmount;
  final double advanceAmount;
  final double balanceAmount;
  final DateTime dateAndTime;
  final String branch;
  final List<int> male;
  final List<int> female;
  final List<int> treatments;

  PatientUpdateEvent({
    required this.token,
    required this.name,
    required this.executive,
    required this.payment,
    required this.phone,
    required this.address,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    required this.dateAndTime,
    required this.branch,
    required this.male,
    required this.female,
    required this.treatments,
  });
}
