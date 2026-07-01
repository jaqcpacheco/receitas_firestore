import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_textfield.dart';
import '../widgets/logo_card.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  final auth = AuthService();

  bool carregando = false;

  Future<void> cadastrar() async {
    setState(() {
      carregando = true;
    });

    final erro = await auth.cadastrar(
      email: emailController.text.trim(),
      senha: senhaController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      carregando = false;
    });

    if (erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erro)),
      );
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      "/home",
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F3EE),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 420,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const LogoCard(
                  subtitulo: "Crie sua conta",
                ),

                const SizedBox(height: 45),

                AppTextField(
                  controller: emailController,
                  hint: "E-mail",
                  icon: Icons.email_outlined,
                ),

                const SizedBox(height: 20),

                AppTextField(
                  controller: senhaController,
                  hint: "Senha",
                  icon: Icons.lock_outline,
                  senha: true,
                ),

                const SizedBox(height: 35),

                AppButton(
                  texto: "Cadastrar",
                  loading: carregando,
                  onPressed: cadastrar,
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Já possui conta?"),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Entrar",
                        style: TextStyle(
                          color: Color(0xffE36A00),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}