import 'package:flutter/material.dart';  
import 'todo_model.dart';  
import 'database_helper.dart';  

class TodoListScreen extends StatefulWidget {  
  const TodoListScreen({super.key});  

  @override  
  _TodoListScreenState createState() => _TodoListScreenState();  
}  

class _TodoListScreenState extends State<TodoListScreen> {  
  final _formKey = GlobalKey<FormState>();  
  final _titleController = TextEditingController();  
  final _descriptionController = TextEditingController();  
  List<Todo> _todos = [];  

  @override  
  void initState() {  
    super.initState();  
    _loadTodos();  
  }  

  Future<void> _loadTodos() async {  
    final todos = await DatabaseHelper.instance.getAllTodos();  
    setState(() {  
      _todos = todos;  
    });  
  }  

  Future<void> _addOrUpdateTodo() async {  
    if (_formKey.currentState!.validate()) {  
      final todo = Todo(  
        title: _titleController.text,  
        description: _descriptionController.text,  
      );  
      await DatabaseHelper.instance.insertTodo(todo);  
      _titleController.clear();  
      _descriptionController.clear();  
      _loadTodos();  
    }  
  }  

  Future<void> _deleteTodo(int id) async {  
    await DatabaseHelper.instance.deleteTodo(id);  
    _loadTodos();  
  }  

  @override  
  void dispose() {  
    _titleController.dispose();  
    _descriptionController.dispose();  
    super.dispose();  
  }  

  @override  
  Widget build(BuildContext context) {  
    return Scaffold(  
      appBar: AppBar(  
        title: const Text('Todo List Manager (SQLite)'),  
      ),  
      body: Padding(  
        padding: const EdgeInsets.all(16.0),  
        child: Column(  
          children: [  
            Form(  
              key: _formKey,  
              child: Column(  
                children: [  
                  TextFormField(  
                    controller: _titleController,  
                    decoration: const InputDecoration(  
                      hintText: 'Enter Todo Title',  
                      border: OutlineInputBorder(),  
                    ),  
                    validator: (value) {  
                      if (value == null || value.isEmpty) {  
                        return 'Please enter a title';  
                      }  
                      return null;  
                    },  
                  ),  
                  const SizedBox(height: 8.0),  
                  TextFormField(  
                    controller: _descriptionController,  
                    decoration: const InputDecoration(  
                      hintText: 'Enter Todo Description',  
                      border: OutlineInputBorder(),  
                    ),  
                  ),  
                  const SizedBox(height: 16.0),  
                  ElevatedButton(  
                    onPressed: _addOrUpdateTodo,  
                    child: const Text('Add Todo'),  
                  ),  
                ],  
              ),  
            ),  
            const SizedBox(height: 16.0),  
            Expanded(  
              child: ListView.builder(  
                itemCount: _todos.length,  
                itemBuilder: (context, index) {  
                  final todo = _todos[index];  
                  return Card(  
                    margin: const EdgeInsets.symmetric(vertical: 4.0),  
                    child: ListTile(  
                      title: Text(todo.title),  
                      subtitle: Text(todo.description),  
                      trailing: IconButton(  
                        icon: const Icon(Icons.delete, color: Colors.red),  
                        onPressed: () => _deleteTodo(todo.id!),  
                      ),  
                    ),  
                  );  
                },  
              ),  
            ),  
          ],  
        ),  
      ),  
    );  
  }  
}  