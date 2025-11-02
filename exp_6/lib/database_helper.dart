import 'package:sqflite/sqflite.dart';  
import 'package:path/path.dart';  
import 'package:path_provider/path_provider.dart';  
import 'dart:io';  
import 'todo_model.dart';  

class DatabaseHelper {  
  // Create database instances – single object only  
  static Database? _database;  
  static DatabaseHelper instance = DatabaseHelper._privateConstructor();  
  DatabaseHelper._privateConstructor();  

  // Create Database and Table  
  Future<Database> get database async {  
    if (_database != null) return _database!;  

    Directory dir = await getApplicationDocumentsDirectory();  
    String path = join(dir.path, "todos.db");  

    _database = await openDatabase(  
      path,  
      version: 1,  
      onCreate: (db, version) async {  
        String sql = "CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT)";  
        await db.execute(sql);  
      },  
    );  
    return _database!;  
  }  

  // Insert Todo  
  Future<int> insertTodo(Todo todo) async {  
    Database db = await instance.database;  
    return await db.insert('todos', {  
      'title': todo.title,  
      'description': todo.description,  
    });  
  }  

  // Read All Todos  
  Future<List<Todo>> getAllTodos() async {  
    Database db = await instance.database;  
    final rows = await db.query('todos');  
    return rows.map((row) => Todo.fromRow(row)).toList();  
  }  

  // Update Todo  
  Future<int> updateTodo(Todo todo) async {  
    Database db = await instance.database;  
    return await db.update(  
      'todos',  
      {'title': todo.title, 'description': todo.description},  
      where: 'id = ?',  
      whereArgs: [todo.id],  
    );  
  }  

  // Delete Todo  
  Future<int> deleteTodo(int id) async {  
    Database db = await instance.database;  
    return await db.delete(  
      'todos',  
      where: 'id = ?',  
      whereArgs: [id],  
    );  
  }  
}  