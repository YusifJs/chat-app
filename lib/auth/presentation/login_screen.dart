import 'package:chat_app/core/widgets/custom_button.dart';
import 'package:chat_app/core/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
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
          Text("Sign In"),
          CustomTextField(),
          CustomTextField(),
          CustomButton(
            onTap: () {
              var auth = FirebaseAuth.instance;
             
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Don't have an account?"),
              GestureDetector(
                child: Text("Sign Up"),
                onTap: () {
                  Navigator.pushNamed(context, 'LoginPage');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
