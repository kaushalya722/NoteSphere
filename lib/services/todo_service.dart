import 'package:hive/hive.dart';
import 'package:notesphere_app/models/todo_model.dart';

class TodoServices {

  //all todos
  List<TodoModel> todos = [
    TodoModel(
      title: "Read a Book",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
    TodoModel(
      title: "Go for a Walk",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
    TodoModel(
      title: "Complete Assignment",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
  ];

  // Create the database reference for todos
  final _myBox = Hive.box("todos");

  //check wheather the user is new user
  Future <bool> isNewUser() async {
    return _myBox.isEmpty;
  }

  //method to create the initial todos if the box is empty
  Future<void> createIntialTodos() async {
      if(_myBox.isEmpty){
        await _myBox.put("todos", todos);
      }
  }

  //method to load the todos
  Future<dynamic> loadTodos() async {
    final dynamic todos = await _myBox.get("todos");
    if(todos != null && todos is List<dynamic>){
       return todos.cast<TodoModel>().toList();
    }

    return[];
  }

  //mark the todo as done
  Future<void> markAsDone(TodoModel todo) async{
    try{
      final dynamic allTodos = await _myBox.get("todos");
      final int index = allTodos.indexWhere((element) => element.id == todo.id);
      allTodos[index] == todo;

      await _myBox.put("todos", allTodos);
    }
    catch(error){
      print(error.toString());
    }
  }

  //method to add todo
  Future<void> addTodos(TodoModel todo) async{
    try{
    final dynamic allTodos =  await _myBox.get("todos");
    allTodos.add(todo);

    await _myBox.put("todos", allTodos);
    }
    catch(err){
      print(err.toString());
    }
  }
      
}