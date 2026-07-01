import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String?> login({
    required String email,
    required String senha,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: senha,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          return 'E-mail inválido.';

        case 'invalid-credential':
          return 'E-mail ou senha incorretos.';

        case 'user-not-found':
          return 'Usuário não encontrado.';

        case 'wrong-password':
          return 'Senha incorreta.';

        default:
          return e.message;
      }
    }
  }

  Future<String?> cadastrar({
    required String email,
    required String senha,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: senha,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'Este e-mail já está cadastrado.';

        case 'invalid-email':
          return 'E-mail inválido.';

        case 'weak-password':
          return 'A senha deve ter pelo menos 6 caracteres.';

        default:
          return e.message;
      }
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? get usuario => _auth.currentUser;
}