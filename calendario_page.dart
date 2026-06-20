import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'tarefas_page.dart';

class CalendarioPage extends StatefulWidget {
  const CalendarioPage({super.key});

  @override
  State<CalendarioPage> createState() => _CalendarioPageState();
}

class _CalendarioPageState extends State<CalendarioPage> {

  // Guarda o dia selecionado pelo usuário.
  DateTime _diaSelecionado = DateTime.now();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.deepPurple.shade50,

      appBar: AppBar(
        title: const Text("Calendário"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            // Exibe o calendário.
            TableCalendar(

              firstDay: DateTime.utc(2020, 1, 1),

              lastDay: DateTime.utc(2035, 12, 31),

              focusedDay: _diaSelecionado,

              selectedDayPredicate: (day) {
                return isSameDay(day, _diaSelecionado);
              },

              onDaySelected: (selectedDay, focusedDay) {

                // Atualiza a data escolhida.
                setState(() {
                  _diaSelecionado = selectedDay;
                });

                // Abre a tela de tarefas do dia selecionado.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TarefasPage(
                      dataSelecionada: selectedDay,
                    ),
                  ),
                );

              },

            ),

            const SizedBox(height: 30),

            Text(

              "Data selecionada:",

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),

            ),

            const SizedBox(height: 10),

            Text(

              "${_diaSelecionado.day}/${_diaSelecionado.month}/${_diaSelecionado.year}",

              style: const TextStyle(
                fontSize: 20,
              ),

            ),

          ],

        ),

      ),

    );

  }

}