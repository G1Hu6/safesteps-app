import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/view/pages/signup_screen.dart';
import 'package:safesteps/view/widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String _enteredEmail = '';

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      _forgetPassword();
    }
  }

  void _forgetPassword() async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _enteredEmail);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Reset password link send to email...')));
    } on FirebaseAuthException catch (error) {
      if (error.code == 'auth/invalid-email') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid email address...')));
      } else if (error.code == 'auth/user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Valid user not found !!! Try again...')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final myStyle = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 140),
              Text("Password Recovery", style: myStyle.headlineLarge),
              const SizedBox(height: 10),
              Text(
                "Password reset link send to email",
                style: myStyle.titleSmall,
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: CustomTextField(
                  hintText: "www.xyz@gmail.com",
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        !value.contains('@')) {
                      return 'Please enter valid email';
                    }

                    return null;
                  },
                  onSaved: (value) => _enteredEmail = value!.trim(),
                ),
              ),
              ElevatedButton(
                onPressed: _onSubmit,
                child: Text(
                  "Send Link",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              const SizedBox(height: 40),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "Don’t have an account?",
                  style: myStyle.bodyLarge!.copyWith(
                    color: const Color.fromRGBO(112, 123, 129, 1),
                  ),
                  children: [
                    TextSpan(
                      text: " Create",
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return const SignupScreen();
                              },
                            ),
                          );
                        },
                      style: TextStyle(color: AppColor.kprimaryColor),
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
