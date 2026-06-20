import 'package:flutter/material.dart';
import 'screens/login_page.dart';

void main() {
  // O aplicativo começa a ser executado por aqui.
  runApp(const MeuAplicativo());
}

// Classe principal do aplicativo.
class MeuAplicativo extends StatelessWidget {
  const MeuAplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Remove a faixa "Debug" do canto da tela.
      debugShowCheckedModeBanner: false,

      // Nome do aplicativo.
      title: 'Agenda de Tarefas',

      // Define a cor principal utilizada no aplicativo.
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),

      // A primeira tela que será aberta é a de login.
      home: const LoginPage(),
    );
  }
}