import 'package:careercompass/cubit/login_cubit/login_cubit.dart';
import 'package:careercompass/widgets/custom_textfield.dart';
import 'package:careercompass/widgets/cutom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: Column(
            children: [
              Image.asset(
                "assets/images/job.png",
                width: 180,
              ),
              SizedBox(height: 30),
              Text(
                "Career Compass",
                style: TextTheme.of(context).headlineMedium,
              ),
              Expanded(
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(
                        "assets/images/green-rectangle.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("Log in",
                                style:
                                    Theme.of(context).textTheme.displayLarge),
                            CustomTextfield(
                                controller: email,
                                title: "Email",
                                hintText: "name@example"),
                            CustomTextfield(
                              controller: password,
                              title: "Password",
                              hintText: "Enter password",
                              showPasswordToggle: true,
                            ),
                            SizedBox(height: 15),
                            BlocBuilder<LoginCubit, bool>(
                                builder: (context, isLoading) {
                              return CustomButton(
                                text: "Log in",
                                onPressed: () {
                                  context.read<LoginCubit>().login();
                                },
                                isLoading: isLoading,
                                color: Colors.white,
                                textColor: Color(0xff004030),
                                fontSize: 16,
                                horizontalPadding: 125,
                              );
                            }),
                            const SizedBox(height: 20),
                            GestureDetector(
                              child: Text(
                                "Forgot password?",
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            const SizedBox(height: 160),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Don`t have an account? ",
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacementNamed(context, '/signup');
                                  },
                                  child: Text("sign up",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
