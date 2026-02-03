import 'package:a/cubits/user_cubit.dart';
import 'package:a/cubits/user_state.dart';
import 'package:a/models/request_model.dart';
import 'package:a/widgets/custom_text_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'RegisterScreen';
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: BlocConsumer<UserCubit, UserState>(
            listener: (context, state) {
              if (state is SuccessUserState) {
                showDialog(context: context, builder: (context) => Text(''));
              }
            },
            builder: (context, state) {
              final myCubit = context.read<UserCubit>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 70),
                  Text(
                    'Create Account',
                    style: TextStyle(
                      color: Color(0xff247CFF),
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Sign up now and start exploring all that our\n app has to offer. We're excited to welcome\n you to our community!",
                    style: TextStyle(
                      color: Color(0xff757575),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 50),
                  CustomTextFeild(
                    text: 'Email',
                    textEditingController: emailController,
                  ),
                  SizedBox(height: 15),
                  CustomTextFeild(
                    text: 'Name',
                    textEditingController: nameController,
                  ),
                  SizedBox(height: 15),
                  CustomTextFeild(
                    text: 'password',
                    textEditingController: passwordController,
                  ),
                  SizedBox(height: 15),
                  CustomTextFeild(
                    text: 'confirmPassword',
                    textEditingController: confirmPasswordController,
                  ),
                  SizedBox(height: 15),
                  CustomTextFeild(
                    text: 'phone',
                    textEditingController: phoneController,
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(15),
                      backgroundColor: Color(0xff247CFF),
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(18),
                      ),
                    ),
                    onPressed: () {
                      RequestModel requestModel = RequestModel(
                        name: nameController.text,
                        email: emailController.text,
                        phone: phoneController.text,
                        gender: 0,
                        password: passwordController.text,
                        password_confirmation: confirmPasswordController.text,
                      );
                      myCubit.apiServices.getData(requestModel);
                    },
                    child: Text(
                      'Create Account',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
