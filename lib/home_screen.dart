import 'package:a/cubits/user_cubit.dart';
import 'package:a/cubits/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    context.read<UserCubit>().getUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        if (state is SuccessUserState) {
          return Scaffold(
            appBar: AppBar(title: Text(
              state.userModel[0].name), centerTitle: true),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                   CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      state.userModel[1].avatar,
                    ),
                  ),
                  const SizedBox(height: 20),
                   Text(
                    state.userModel[2].name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                   Text(
                    state.userModel[3].email,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 5),
                   Text(
                    state.userModel[4].role,
                    style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                  ),
                ],
              ),
            ),
          );
        } else {
          return Text('error');
        }
      },
    );
  }
}
