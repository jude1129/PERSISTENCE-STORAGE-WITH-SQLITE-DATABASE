import 'package:flutter/material.dart';  
import 'todo_list_screen.dart';  

void main() {  
  runApp(const TodoListManagerApp());  
}  

class TodoListManagerApp extends StatelessWidget {  
  const TodoListManagerApp({super.key});  

  @override  
  Widget build(BuildContext context) {  
    return MaterialApp(  
      title: 'Todo List Manager with SQLite',  
      theme: ThemeData(  
        primarySwatch: Colors.blue,  
      ),  
      home: const TodoListScreen(),  
    );  
  }  
}  