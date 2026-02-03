import 'package:a/user_model.dart';

class UserState {}

class InitailUserState extends UserState {}

class LoadingUserState extends UserState {}

class SuccessUserState extends UserState {
  final List<UserModel> userModel;

  SuccessUserState({required this.userModel});
}

class ErrorUserState extends UserState {
  final String errorMessage;
  ErrorUserState({required this.errorMessage});
}
