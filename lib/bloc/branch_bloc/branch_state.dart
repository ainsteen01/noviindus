part of 'branch_bloc.dart';
abstract class BranchState {}

class BranchInitalState extends BranchState{}

class BranchLoderState extends BranchState{}

class BranchSuccessState extends BranchState{
  final BranchSuccess branchSuccess;
  BranchSuccessState(this.branchSuccess);
}

class BranchFailState extends BranchState{
  final BranchFail branchFail;
  BranchFailState(this.branchFail);
}