import 'branch_success_model.dart';

sealed class BranchModel {}

class BranchSuccess  extends BranchModel{
  final BranchSuccessResponse branchSuccessResponse;
  BranchSuccess(this.branchSuccessResponse);
}

class BranchFail extends BranchModel{
  final String error;
  BranchFail(this.error);
}