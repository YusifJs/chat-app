import 'package:chat_app/auth/presentation/login_screen.dart';
import 'package:chat_app/auth/presentation/signup_screen.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        'LoginPage': (context) => LoginScreen(),
        'SignUpPage': (context) => SignupScreen(),
      },
      initialRoute: 'LoginPage',
    );
  }
}
