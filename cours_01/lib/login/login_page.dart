import 'package:cours_01/login/login_widgets/continue_button.dart';
import 'package:cours_01/login/login_widgets/continue_with_button.dart';
import 'package:cours_01/login/login_widgets/email_field.dart';
import 'package:cours_01/login/login_widgets/or_separator.dart';
import 'package:cours_01/res/colors.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _email = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Login in or sign up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: Column(
          children: [
            const SizedBox(height: 40),
            EmailField(
              onChanged: (value) {
                setState(() {
                  _email = value;
                });
              },
            ),
            const SizedBox(height: 24),
            ContinueButton(onPressed: _email.isNotEmpty ? () {} : null),

            const SizedBox(height: 40),
            const OrSeparator(),
            const SizedBox(height: 40),

            ContinueWithButton(
              label: 'Apple',
              iconPath: 'assets/apple_logo.svg',
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            ContinueWithButton(
              label: 'Google',
              iconPath: 'assets/google_logo.svg',
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            ContinueWithButton(
              label: 'Facebook',
              iconPath: 'assets/facebook_logo.svg',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
