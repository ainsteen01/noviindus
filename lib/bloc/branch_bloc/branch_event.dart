part of 'branch_bloc.dart';

abstract class BranchEvent {}

class BranchFetchEvent extends BranchEvent{
  final String token;
  BranchFetchEvent(this.token);
}