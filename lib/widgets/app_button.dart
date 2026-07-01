import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {

  final String texto;
  final VoidCallback onPressed;
  final bool loading;

  const AppButton({

    super.key,

    required this.texto,

    required this.onPressed,

    this.loading = false,

  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: double.infinity,

      height: 58,

      child: ElevatedButton(

        onPressed: loading ? null : onPressed,

        style: ElevatedButton.styleFrom(

          backgroundColor:
              const Color(0xffE36A00),

          foregroundColor: Colors.white,

          shape: RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(18),

          ),

          elevation: 6,

        ),

        child: loading

            ? const CircularProgressIndicator(
                color: Colors.white,
              )

            : Text(

                texto,

                style: const TextStyle(

                  fontSize: 18,

                  fontWeight: FontWeight.bold,

                ),

              ),
      ),
    );
  }
}