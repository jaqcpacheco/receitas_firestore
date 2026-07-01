import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_textfield.dart';
import '../widgets/logo_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  final auth = AuthService();

  bool carregando = false;

  Future<void> login() async {
    setState(() {
      carregando = true;
    });

    final erro = await auth.login(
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
                  subtitulo: "Bem-vindo de volta!",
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
                  texto: "Entrar",
                  loading: carregando,
                  onPressed: login,
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Text(
                      "Não possui conta?",
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          "/cadastro",
                        );
                      },
                      child: const Text(
                        "Criar uma conta",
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