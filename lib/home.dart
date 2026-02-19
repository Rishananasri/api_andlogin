import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/controller.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Consumer<Controller>(
          builder: (context, value, child) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Name: ${value.profile!.name}"),
              Text("Role: ${value.profile!.role}"),
              Image.network("${value.profile!.avatar}"),
            ],
          ),
        ),
      ),
    );
  }
}
