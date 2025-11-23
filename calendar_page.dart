import 'package:flutter/material.dart';
import 'tasks_page.dart';

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calendário"),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CalendarDatePicker(
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            initialDate: selectedDate,
            onDateChanged: (value) {
              setState(() => selectedDate = value);
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => TasksPage(date: selectedDate),
              ));
            },
            child: Text("Ver tarefas do dia"),
          )
        ],
      ),
    );
  }
}

