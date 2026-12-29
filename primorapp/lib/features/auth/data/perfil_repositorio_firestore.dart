import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:primorapp/core/constantes.dart';
import 'package:primorapp/core/firebase_providers.dart';
import 'package:primorapp/features/auth/domain/perfil_repositorio.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'perfil_repositorio_firestore.g.dart';

@Riverpod(keepAlive: true)
PerfilRepositorio perfilRepositorio(Ref ref) =>
    PerfilRepositorioFirestore(ref.watch(firestoreProvider));

/// [PerfilRepositorio] sobre la colección `usuarios`.
class PerfilRepositorioFirestore implements PerfilRepositorio {
  PerfilRepositorioFirestore(this._db);

  final FirebaseFirestore _db;

  @override
  Stream<PerfilUsuario?> observarPerfil(String uid) => _db
      .collection(Colecciones.usuarios)
      .doc(uid)
      .snapshots()
      .map((doc) => perfilDesdeFirestore(uid, doc.data()));
}

/// Convierte el documento `usuarios/{uid}` al modelo de dominio.
///
/// Devuelve `null` si no existe o le faltan campos obligatorios: en ese caso
/// la app trata al usuario como "sin perfil" y bloquea el acceso.
@visibleForTesting
PerfilUsuario? perfilDesdeFirestore(String uid, Map<String, dynamic>? datos) {
  if (datos == null) return null;
  final rol = RolUsuario.desdeValor(datos['rol']);
  if (rol == null) return null;
  final creadoEn = datos['creadoEn'];
  return PerfilUsuario(
    uid: uid,
    nombre: (datos['nombre'] as String?)?.trim() ?? '',
    email: (datos['email'] as String?)?.trim() ?? '',
    rol: rol,
    // Solo `true` explícito habilita el acceso.
    activo: datos['activo'] == true,
    creadoEn: creadoEn is Timestamp ? creadoEn.toDate() : null,
  );
}
