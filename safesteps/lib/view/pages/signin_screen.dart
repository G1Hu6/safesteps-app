import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/view/init_screen.dart';
import 'package:safesteps/view/pages/forgot_password_screen.dart';
import 'package:safesteps/view/pages/signup_screen.dart';
import 'package:safesteps/view/widgets/custom_text_field.dart';
import 'package:safesteps/view/widgets/sign_footer.dart';

final _firebase = FirebaseAuth.instance;

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  String _enteredEmail = '';
  String _enteredPassword = '';

  final _formKey = GlobalKey<FormState>();

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      print(_enteredEmail);
      print(_enteredPassword);
      _signinUsers();
    }
  }

  void _signinUsers() async {
    try {
      final UserCredential userCredential =
          await _firebase.signInWithEmailAndPassword(
              email: _enteredEmail, password: _enteredPassword);

      print("User = $userCredential");

      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sign-In Successfully...')));
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (context) => const InitScreen()));
    } on FirebaseAuthException catch (error) {
      if (error.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Email is not registered')));
      } else if (error.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Wrong password !!! try again')));
      } else if (error.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User not found !!! try again')));
      } else if (error.code == 'invalid-credential') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Envalid Credential !!! try again')));
      }
      print("Error ${error.code}");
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
              Text("Sign in now", style: myStyle.headlineLarge),
              const SizedBox(height: 10),
              Text(
                "Please sign in to continue our app",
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
              CustomTextField(
                hintText: "Enter Password",
                isHiddenPassword: true,
                validator: (value) {
                  if (value == null || value.trim().length < 6) {
                    return 'Password must be 6 characters long';
                  }

                  return null;
                },
                onSaved: (value) => _enteredPassword = value!.trim(),
                icon: const Icon(Icons.remove_red_eye_outlined),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(160, 10, 0, 40),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const ForgotPasswordScreen()));
                  },
                  child: Text(
                    "Forget Password?",
                    textAlign: TextAlign.right,
                    style: myStyle.bodyLarge!.copyWith(
                      color: AppColor.kprimaryColor,
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _onSubmit,
                child: Text(
                  "Sign In",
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
                      text: " Sign up",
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
                    const TextSpan(text: "\n\nOr connect"),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 70),
                child: SignFooter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
