import 'package:flutter/material.dart';

class LogoCard extends StatelessWidget {
  final String subtitulo;

  const LogoCard({
    super.key,
    required this.subtitulo,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: const Color(0xffE36A00),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.orange,
                blurRadius: 18,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: const Icon(
            Icons.restaurant_menu,
            color: Colors.white,
            size: 45,
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          "Receitas Firestore",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: Color(0xff3B2B22),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          subtitulo,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.brown,
          ),
        ),
      ],
    );
  }
}