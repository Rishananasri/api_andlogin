import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/controller.dart';
import 'package:task_manager/home.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});

  final TextEditingController emailcr = TextEditingController();
  final TextEditingController passwordcr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<Controller>(
        builder: (context, controller, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: TextField(controller: emailcr),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: TextField(controller: passwordcr),
                ),
                ElevatedButton(
                  onPressed: () async {
                    bool check = await controller.fetch(
                      emailcr.text.trim(),
                      passwordcr.text.trim(),
                    );

                    if (check) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Home()),
                      );
                    }
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
