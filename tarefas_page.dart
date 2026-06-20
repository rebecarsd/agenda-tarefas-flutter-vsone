import 'package:flutter/material.dart';
import '../models/tarefa.dart';

class TarefasPage extends StatefulWidget {
  final DateTime dataSelecionada;

  const TarefasPage({
    super.key,
    required this.dataSelecionada,
  });

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {
  // Lista onde as tarefas serão armazenadas.
  final List<Tarefa> tarefas = [];

  // Controlador usado para capturar o texto digitado.
  final TextEditingController controller = TextEditingController();

  // Organiza as tarefas conforme o enunciado:
  // pendentes primeiro e depois concluídas.
  // Dentro de cada grupo, ordem alfabética.
  void ordenarTarefas() {
    tarefas.sort((a, b) {
      if (a.concluida != b.concluida) {
        return a.concluida ? 1 : -1;
      }

      return a.titulo.toLowerCase().compareTo(
        b.titulo.toLowerCase(),
      );
    });
  }

  // Janela para adicionar uma nova tarefa.
  void adicionarTarefa() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nova tarefa"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Digite a tarefa",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.clear();
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    tarefas.add(
                      Tarefa(
                        titulo: controller.text.trim(),
                      ),
                    );

                    ordenarTarefas();
                  });

                  controller.clear();
                  Navigator.pop(context);
                }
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
    String data =
        "${widget.dataSelecionada.day}/${widget.dataSelecionada.month}/${widget.dataSelecionada.year}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Tarefas"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple.shade50,
            child: Text(
              "Data selecionada: $data",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: tarefas.isEmpty
                ? const Center(
              child: Text(
                "Nenhuma tarefa cadastrada.",
                style: TextStyle(fontSize: 18),
              ),
            )
                : ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: tarefas[index].concluida,
                      onChanged: (valor) {
                        setState(() {
                          tarefas[index].concluida =
                              valor ?? false;

                          ordenarTarefas();
                        });
                      },
                    ),

                    title: Text(
                      tarefas[index].titulo,
                      style: TextStyle(
                        decoration: tarefas[index].concluida
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          tarefas.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: adicionarTarefa,
        child: const Icon(Icons.add),
      ),
    );
  }
}