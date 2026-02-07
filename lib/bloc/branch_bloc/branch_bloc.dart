import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/branch_model/branch_model.dart';
import '../../repository/branch_repository/branch_repository.dart';

part  'branch_event.dart';
part 'branch_state.dart';

class BranchBloc  extends Bloc<BranchEvent, BranchState>{
  final BranchRepository branchRepository;
  BranchBloc(this.branchRepository):super(BranchInitalState()){
    on<BranchFetchEvent>((evnet, emit) async {
      final data =await  branchRepository.fetchBranch(evnet.token);
      if(data is BranchSuccess){
        emit(BranchSuccessState(data));
      }else if(data is BranchFail){
        emit(BranchFailState(data));
      }
    });
  }
}