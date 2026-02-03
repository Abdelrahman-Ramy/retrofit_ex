import 'package:a/api.dart';
import 'package:a/cubits/user_state.dart';
import 'package:a/user_model.dart';
import 'package:bloc/bloc.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit(this.apiServices) : super(InitailUserState());

  ApiServices apiServices;

  Future<void> getUser() async{
    emit(LoadingUserState());
    try {
      // List<UserModel> userList = await apiServices.getData();
      // emit(SuccessUserState(userModel: userList));
    } catch (e) {
      emit(ErrorUserState(errorMessage: e.toString()));
    }
  }
}
