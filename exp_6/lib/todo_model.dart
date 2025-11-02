class Todo {  
  int? id;  // Primary Key  
  String title;  // Column 1  
  String description;  // Column 2  

  Todo({  
    this.id,  
    required this.title,  
    required this.description,  
  });  

  // Convert row from database → Todo object  
  factory Todo.fromRow(Map<String, dynamic> row) {  
    return Todo(  
      id: row['id'],  
      title: row['title'],  
      description: row['description'],  
    );  
  }  
}  