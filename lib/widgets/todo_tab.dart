import 'package:flutter/material.dart';
import 'package:notesphere_app/helpers/snackbar.dart';
import 'package:notesphere_app/models/todo_model.dart';
import 'package:notesphere_app/services/todo_service.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/widgets/todo_card.dart';

class TodoTab extends StatefulWidget {
  final List<TodoModel> incompletedTodos;
  final List<TodoModel> completedTodos;

  const TodoTab({
    super.key, 
    required this.incompletedTodos, 
    required this.completedTodos});

  @override
  State<TodoTab> createState() => _TodoTabState();
}

class _TodoTabState extends State<TodoTab> {

//mark the todo as done
void _markTodoAsDone(TodoModel todo) async{
  try{
    final TodoModel updatedTodos = TodoModel(
      title: todo.title, 
      date: todo.date, 
      time: todo.time, 
      isDone: true
      );

      await TodoServices().markAsDone(updatedTodos);

      //show snack bar
      AppHelpers.showSnackbar(context, "Marked as Done!");
      setState(() {
        widget.incompletedTodos.remove(todo);
        widget.completedTodos.add(updatedTodos);
      });

      AppRouter.router.go("/todos");

  }catch(error){
    print(error.toString());
    AppHelpers.showSnackbar(context, "Failed to marked as Done!");
  }
}

  @override
  Widget build(BuildContext context) {
    setState(() {
      widget.incompletedTodos.sort((a, b) => a.time.compareTo(b.time));
    });
    return Padding(padding: EdgeInsets.symmetric(horizontal: 10),
    child: Column(
      children: [
        SizedBox(height: 20,),
        Expanded(
          child: ListView.builder(
            itemCount: widget.incompletedTodos.length,
            itemBuilder: (context, index) {
              final TodoModel todo = widget.incompletedTodos[index];
              return ToDoCard(
                todo: todo, 
                isCompleted: false,
                onCheckBoxChecked: () => _markTodoAsDone(todo),
                
                );
            },))
      ],
    ),
    );
  }
}