import 'package:flutter/material.dart';
import 'package:safesteps/services/auth.dart';

class SignFooter extends StatelessWidget {
  const SignFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () {
            AuthServices().signInWithGoogle(context);
          },
          child: Container(
            width: 50,
            height: 50,
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromARGB(255, 245, 245, 249),
            ),
            child: Image.asset("assets/images/google.png"),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color.fromARGB(255, 245, 245, 249),
          ),
          child: Image.asset("assets/images/apple.png"),
        ),
      ],
    );
  }
}
