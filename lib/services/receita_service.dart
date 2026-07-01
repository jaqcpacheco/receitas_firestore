import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/receita.dart';

class ReceitaService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<List<Receita>> listar() async {
    final uid = auth.currentUser!.uid;

    final snapshot = await firestore
        .collection("receitas")
        .where("uid", isEqualTo: uid)
        .get();

    return snapshot.docs.map((doc) {
      return Receita.fromMap(
        doc.id,
        doc.data(),
      );
    }).toList();
  }

  Future<void> adicionar(Receita receita) async {
    final uid = auth.currentUser!.uid;

    final dados = receita.toMap();

    dados["uid"] = uid;

    await firestore
        .collection("receitas")
        .add(dados);
  }

  Future<void> remover(String id) async {
    await firestore
        .collection("receitas")
        .doc(id)
        .delete();
  }
}