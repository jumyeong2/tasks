import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'todolist',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String name = '주명';

  List<ToDoEntity> list = [];

  void addTodo() {
    setState(() {
      todos.add("새 할 일 ${todos.length + 1}");
    });
  }

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "$name's Tasks",
          style: const TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 20),
        ),
      ),
      body:
        list.isEmpty
        ? EmptyScreen(name)
              : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return ToDoview(
                    toDo: list,
                    onToggleDone: () => toggleDone(index),
                    onToggleFavorite: () => toggleFavorite(index),
                    index: index,
                  );
                },
              ),