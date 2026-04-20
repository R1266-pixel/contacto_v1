import 'package:flutter/material.dart';
import 'screens/lista_contactos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contactos',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListaContactos(),
    );
  }
}
