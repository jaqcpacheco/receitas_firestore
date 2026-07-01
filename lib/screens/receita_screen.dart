import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../services/auth_service.dart';
import '../services/receita_service.dart';

class ReceitaScreen extends StatefulWidget {
  const ReceitaScreen({super.key});

  @override
  State<ReceitaScreen> createState() => _ReceitaScreenState();
}

class _ReceitaScreenState extends State<ReceitaScreen> {
  final ReceitaService service = ReceitaService();
  final AuthService auth = AuthService();

  late Future<List<Receita>> receitas;

  @override
  void initState() {
    super.initState();
    atualizar();
  }

  void atualizar() {
    receitas = service.listar();
  }

  String emojiCategoria(String categoria) {
    switch (categoria.toLowerCase()) {
      case "massas":
        return "🍝";
      case "doces":
        return "🍰";
      case "carnes":
        return "🥩";
      case "bebidas":
        return "🥤";
      case "saladas":
        return "🥗";
      case "café":
        return "☕";
      case "pizza":
        return "🍕";
      case "peixes":
        return "🐟";
      default:
        return "🍳";
    }
  }

  Future<void> logout() async {
    await auth.logout();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      "/login",
      (route) => false,
    );
  }

  Future<void> excluir(String id) async {
    await service.remover(id);

    setState(() {
      atualizar();
    });
  }

  Future<void> novaReceita() async {
    final nome = TextEditingController();
    final categoria = TextEditingController();
    final tempo = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.restaurant_menu,
                color: Color(0xffE36A00),
              ),
              SizedBox(width: 10),
              Text("Nova Receita"),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nome,
                  decoration: const InputDecoration(
                    labelText: "Nome",
                  ),
                ),
                TextField(
                  controller: categoria,
                  decoration: const InputDecoration(
                    labelText: "Categoria",
                  ),
                ),
                TextField(
                  controller: tempo,
                  decoration: const InputDecoration(
                    labelText: "Tempo de preparo",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffE36A00),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                await service.adicionar(
                  Receita(
                    nome: nome.text,
                    categoria: categoria.text,
                    tempo: tempo.text,
                  ),
                );

                if (!mounted) return;

                Navigator.pop(context);

                setState(() {
                  atualizar();
                });
              },
              child: const Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F3EE),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Receitas Firestore",
          style: TextStyle(
            color: Color(0xff3B2B22),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(
              Icons.logout,
              color: Color(0xffE36A00),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xffE36A00),
        foregroundColor: Colors.white,
        onPressed: novaReceita,
        icon: const Icon(Icons.add),
        label: const Text("Nova Receita"),
      ),

      body: Column(
        children: [

          const Padding(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "👋 Bem-vindo!",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Sua coleção de receitas",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3B2B22),
                  ),
                ),

              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Receita>>(
              future: receitas,
              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Text("Erro ao carregar receitas."),
                  );
                }

                if (!snapshot.hasData ||
                    snapshot.data!.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [

                        Icon(
                          Icons.restaurant_menu,
                          size: 90,
                          color: Colors.orange,
                        ),

                        SizedBox(height: 20),

                        Text(
                          "Sua coleção está vazia",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Clique no botão + para adicionar\nsua primeira receita.",
                          textAlign: TextAlign.center,
                        ),

                      ],
                    ),
                  );
                }

                final lista = snapshot.data!;

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  itemCount: lista.length,
                  itemBuilder: (context, index) {

                    final receita = lista[index];

                    return Container(
                      margin: const EdgeInsets.only(
                        bottom: 18,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.all(20),

                        leading: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: const Color(0xffE36A00),
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          receita.nome,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Padding(
                          padding: const EdgeInsets.only(
                            top: 8,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                "${emojiCategoria(receita.categoria)} ${receita.categoria}",
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "⏱ ${receita.tempo}",
                              ),

                            ],
                          ),
                        ),

                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            excluir(receita.id!);
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}