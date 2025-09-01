import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cliente.dart';


class FirebaseService {
  final _col = FirebaseFirestore.instance.collection('clientes');

  Stream<List<Cliente>> streamClientes() {
    return _col.orderBy('nombre').snapshots().map((snap) => snap.docs
      .map((d) => Cliente.fromDoc(d.id, d.data()))
      .toList());
}

  Future<void> addCliente(Cliente c) async {
    await _col.add(c.toMap());
  }

  Future<void> deleteCliente(String id) async {
    await _col.doc(id).delete();
  }
}
