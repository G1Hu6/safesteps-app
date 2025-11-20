import 'package:flutter/material.dart';
import 'package:safesteps/utils/constants.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    required this.hintText,
    required this.validator,
    required this.onSaved,
    this.icon,
    this.labelStyle,
    this.prefixIcon,
    this.bgColor,
    this.keyboardType,
    this.isHiddenPassword,
  });

  final String hintText;
  final FormFieldValidator<String>? validator;
  final void Function(String?)? onSaved;
  bool? isHiddenPassword;
  TextInputType? keyboardType;
  Widget? icon;
  Color? bgColor;
  TextStyle? labelStyle;
  Icon? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: (keyboardType==null)?TextInputType.text:keyboardType,
      validator: validator,
      onSaved: onSaved,
      obscureText: (isHiddenPassword == null) ? false : isHiddenPassword!,
      decoration: InputDecoration(
        filled: true,
        fillColor:
            (bgColor == null)
                ? const Color.fromARGB(255, 245, 245, 249)
                : bgColor,
        prefixIcon: prefixIcon,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.kprimaryColor, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Color.fromRGBO(27, 30, 40, 1),
        ),
        suffixIcon: icon,
      ),
    );
  }
}
