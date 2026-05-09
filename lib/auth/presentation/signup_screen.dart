import 'package:chat_app/core/errors/firebase_error_mapper.dart';
import 'package:chat_app/core/widgets/custom_button.dart';
import 'package:chat_app/core/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  String? email;
  String? password;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff2b475E),
      body: Column(
        children: [
          Image.asset('assets/images/scholar.png'),
          Text("Scholar Chat"),
          Text("Sign Up"),
          CustomTextField(),
          CustomTextField(),
          CustomTextField(
            hintText: 'Email',
            onChanged: (data) {
              email = data;
            },
          ),
          CustomTextField(
            hintText: 'Password',
            onChanged: (data) {
              password = data;
            },
          ),
          CustomButton(
            text: "Sign Up",
            onTap: () async {
              try {
                await userRegister();
              } on FirebaseAuthException catch (e) {
                showErrorSnackBar(e, context);
              }
              showSuccessSnackBar(context);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("ALready have an account?"),
              GestureDetector(
                child: Text("Sign In"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void showSuccessSnackBar(BuildContext context) {
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Email Created Sucessfully")),
    );
  }

  void showErrorSnackBar(FirebaseAuthException e, BuildContext context) {
    final errorMessage = mapFirebaseAuthException(e);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(errorMessage)));
  }

  Future<void> userRegister() async {
      final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email!,
          password: password!,
        );
  }
}
