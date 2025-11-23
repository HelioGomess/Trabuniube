import 'package:flutter/material.dart';
import 'task_model.dart';

class TasksPage extends StatefulWidget {
  final DateTime date;

  TasksPage({required this.date});

  @override
  _TasksPageState createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = [];

  void addTask() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Adicionar tarefa"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: "Nome da tarefa"),
        ),
        actions: [
          TextButton(
            child: Text("Cancelar"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: Text("Adicionar"),
            onPressed: () {
              setState(() {
                tasks.add(Task(controller.text));
                sortTasks();
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void sortTasks() {
    tasks.sort((a, b) {
      if (a.done == b.done) {
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }
      return a.done ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tarefas do dia"),
        backgroundColor: Colors.purple,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: addTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, index) {
          var t = tasks[index];
          return ListTile(
            title: Text(
              t.name,
              style: TextStyle(
                decoration: t.done ? TextDecoration.lineThrough : null,
              ),
            ),
            leading: Checkbox(
              value: t.done,
              onChanged: (value) {
                setState(() {
                  t.done = value!;
                  sortTasks();
                });
              },
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  tasks.removeAt(index);
                });
              },
            ),
          );
        },
      ),
    );
  }
}
