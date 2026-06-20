import 'package:flutter/material.dart';
import 'cadastro_page.dart';
import 'calendario_page.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // O Scaffold cria a estrutura principal da tela.
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,

      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            // Ícone que representa o aplicativo.
            const Icon(
              Icons.calendar_month,
              size: 90,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 20),

            const Text(
              "Agenda de Tarefas",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 40),

            // Campo para digitar o e-mail.
            const TextField(
              decoration: InputDecoration(
                labelText: "E-mail",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 20),

            // Campo para digitar a senha.
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Senha",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  // Depois do login, abre a tela do calendário.
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CalendarioPage(),
                    ),
                  );

                },

                child: const Text("Entrar"),
              ),
            ),

            TextButton(

              onPressed: () {

                // Abre a tela de cadastro.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CadastroPage(),
                  ),
                );

              },

              child: const Text("Criar conta"),
            ),
          ],
        ),
      ),
    );
  }
}