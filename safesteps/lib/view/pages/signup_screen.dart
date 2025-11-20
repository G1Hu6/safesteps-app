import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/controller/user_controller.dart';
import 'package:safesteps/services/storage_service.dart';
import 'package:safesteps/view/widgets/custom_text_field.dart';
import 'package:safesteps/view/widgets/sign_footer.dart';
import 'package:safesteps/view/widgets/user_image_picker.dart';

final _firebase = FirebaseAuth.instance;

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  String _enteredName = '';
  String _enteredEmail = '';
  String _enteredPassword = '';
  File? _pickedImage;
  String _emergencyContact = '';

  final _formKey = GlobalKey<FormState>();

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      print(_enteredEmail);
      print(_enteredPassword);
      print(_enteredName);
      _signupUsers();
    }
  }

  void _signupUsers() async {
    try {
      UserCredential userCredential =
          await _firebase.createUserWithEmailAndPassword(
              email: _enteredEmail, password: _enteredPassword);
      print("USER = $userCredential");
      log("USER");
      String profileImageUrl = await ref.read(storageServiceProvider).uploadFile(file: _pickedImage!, bucketName: "profiles", storagePath: userCredential.user!.uid);
      await ref.read(userControllerProvider).createUser(username: _enteredName, email: _enteredEmail, emergencyContact: _emergencyContact,profileImageUrl:profileImageUrl);
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registered Successfully...')));
    } on FirebaseAuthException catch (error) {
      if (error.code == 'weak-password') {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Your Password is to weak')));
      } else if (error.code == 'email-already-in-use') {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Email already exsits please try another')));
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
              Text("Sign up now", style: myStyle.headlineLarge),
              const SizedBox(height: 10),
              Text(
                textAlign: TextAlign.center,
                "Please fill the details and create account",
                style: myStyle.titleSmall,
              ),
              const SizedBox(height: 20),
              UserImagePicker(
                onPickImage: (image) {
                  _pickedImage = image!;
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: CustomTextField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter valid name';
                    }

                    return null;
                  },
                  onSaved: (value) => _enteredName = value!,
                  hintText: "Enter Name",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: CustomTextField(
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        !value.contains('@')) {
                      return 'Please enter valid email';
                    }

                    return null;
                  },
                  onSaved: (value) => _enteredEmail = value!,
                  hintText: "www.xyz@gmail.com",
                ),
              ),
              CustomTextField(
                hintText: "Enter Pasword",
                validator: (value) {
                  if (value == null || value.trim().length < 6) {
                    return 'Password must be 6 characters long';
                  }

                  return null;
                },
                onSaved: (value) => _enteredPassword = value!,
                isHiddenPassword: true,
                icon: const Icon(Icons.remove_red_eye_outlined),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter contact number';
                  }
                  if (!RegExp(r'^\d{10}$').hasMatch(value.trim())) {
                    return 'Enter valid 10-digit number';
                  }
                  return null;
                },
                onSaved: (value) => _emergencyContact = value!,
                hintText: "Enter Emergency Contact",
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(
                height: 25,
              ),
              ElevatedButton(
                onPressed: _onSubmit,
                child: Text(
                  "Sign Up",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              Text(
                "\n\nOr connect",
                style: myStyle.bodyLarge!.copyWith(
                  color: const Color.fromRGBO(112, 123, 129, 1),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: SignFooter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
