import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cliente.dart';
import '../widgets/client_Card.dart';
import 'formulario_Cliente.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  String obtenerIniciales(String nombre) {
    final partes = nombre.trim().split(' ');
    if (partes.isEmpty) return '';
    if (partes.length == 1) return partes.first[0].toUpperCase();
    return (partes.first[0] + partes.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Primorosa - Clientes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ClienteFormPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Estadísticas
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('clientes').snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();
              final totalClientes = snapshot.data!.docs.length;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Total clientes: $totalClientes",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              );
            },
          ),

          // Lista de clientes
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('clientes').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No hay clientes registrados"));
                }

                final clientes = snapshot.data!.docs.map((doc) {
                  return Cliente.fromDoc(doc.id, doc.data() as Map<String, dynamic>);
                }).toList();

                return ListView.builder(
                  itemCount: clientes.length,
                  itemBuilder: (context, index) {
                    final cliente = clientes[index];
                    return ClienteCard(
                      cliente: cliente,
                      obtenerIniciales: obtenerIniciales,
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
