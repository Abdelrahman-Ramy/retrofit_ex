import 'package:a/api.dart';
import 'package:a/cubits/user_cubit.dart';
import 'package:a/onbording_screen.dart';
import 'package:a/register_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  // ApiServices apiServices = ApiServices(Dio());
  // ResponseModel responseModel2 = await apiServices.getData(
  //   RequestModel(
  //     name: 'John Doe',
  //     email: 'jo72n.doe@example.com',
  //     phone: '+20123455567890',
  //     gender: 1,
  //     password: '12345678',
  //     password_confirmation: '12345678',
  //   ),
  // );
  // print(responseModel2.data.token);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit(ApiServices(Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
         initialRoute: OnbordingScreen.routeName,
         routes: {
          OnbordingScreen.routeName : (context) => OnbordingScreen(),
          RegisterScreen.routeName : (context) => RegisterScreen(),
         },
         ),
    );
  }
}
