import 'package:flutter/material.dart';

import '../widgets/custom_textfield.dart';
import '../widgets/cutom_button.dart';

class SignupScreen extends StatelessWidget {
  final TextEditingController email = TextEditingController();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 60),
          CustomTextfield(
            controller: email,
            title: "Email",
            titleColor: Colors.black,
            hintText: "name@example",
          ),
          SizedBox(height: 20),
          CustomButton(
            text: "Create an account",
            onPressed: () {},
            fontSize: 16,
            horizontalPadding: 100,
          )
        ],
      ),
    );
  }
}
