import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(AppTarefas());
}

class AppTarefas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App de Tarefas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: LoginPage(),
    );
  }
}
