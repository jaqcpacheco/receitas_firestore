import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool senha;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.senha = false,
  });

  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: controller,

      obscureText: senha,

      decoration: InputDecoration(

        filled: true,

        fillColor: const Color(0xffF8EFE7),

        prefixIcon: Icon(icon),

        hintText: hint,

        border: OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(18),

          borderSide: BorderSide.none,

        ),

      ),
    );
  }
}