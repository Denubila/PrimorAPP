import 'package:firebase_auth/firebase_auth.dart';
import 'package:primorapp/core/firebase_providers.dart';
import 'package:primorapp/features/auth/domain/auth_repositorio.dart';
import 'package:primorapp/features/auth/domain/fallo_autenticacion.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repositorio_firebase.g.dart';

@Riverpod(keepAlive: true)
AuthRepositorio authRepositorio(Ref ref) =>
    AuthRepositorioFirebase(ref.watch(firebaseAuthProvider));

/// [AuthRepositorio] con Firebase Auth (email/contraseña).
class AuthRepositorioFirebase implements AuthRepositorio {
  AuthRepositorioFirebase(this._auth);

  final FirebaseAuth _auth;

  @override
  Stream<String?> cambiosDeSesion() =>
      _auth.authStateChanges().map((usuario) => usuario?.uid);

  @override
  Future<void> ingresar({
    required String email,
    required String clave,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: clave,
      );
    } on FirebaseAuthException catch (e) {
      throw FalloAutenticacion(e.code);
    }
  }

  @override
  Future<void> cerrarSesion() => _auth.signOut();
}
