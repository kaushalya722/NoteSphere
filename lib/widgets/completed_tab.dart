import 'package:flutter/material.dart';
import 'package:notesphere_app/helpers/snackbar.dart';
import 'package:notesphere_app/models/todo_model.dart';
import 'package:notesphere_app/services/todo_service.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/widgets/todo_card.dart';

class CompletedTab extends StatefulWidget {
  final List<TodoModel> completedTodos;
  final List<TodoModel> incompletedTodos;

  const CompletedTab({
    super.key, 
    required this.completedTodos, 
    required this.incompletedTodos});

  @override
  State<CompletedTab> createState() => _CompletedTabState();
}

class _CompletedTabState extends State<CompletedTab> {

//mark the todo as done
void _markTodoAsUndone(TodoModel todo) async{
  try{
    final TodoModel updatedTodos = TodoModel(
      title: todo.title, 
      date: todo.date, 
      time: todo.time, 
      isDone: false);

      await TodoServices().markAsDone(updatedTodos);
      setState(() {
        widget.completedTodos.remove(todo);
        widget.incompletedTodos.add(todo);
      });

      AppHelpers.showSnackbar(context, "Mark as Undone!");
      AppRouter.router.go("/todos");

  }catch(error){
    print(error.toString());
      AppHelpers.showSnackbar(context, "Failed to mark as Undone!");
  }
}

  @override
  Widget build(BuildContext context) {
     setState(() {
      widget.completedTodos.sort((a, b) => a.time.compareTo(b.time));
    });
    return Padding(padding: EdgeInsets.symmetric(horizontal: 10),
    child: Column(
      children: [
        SizedBox(height: 20,),
        Expanded(
          child: ListView.builder(
            itemCount: widget.completedTodos.length,
            itemBuilder: (context, index) {
              final TodoModel todo = widget.completedTodos[index];
              return ToDoCard(
                todo: todo, 
                isCompleted: false,
                onCheckBoxChecked: () => _markTodoAsUndone(todo),
                
                );
            },))
      ],
    ),
    );
  }
}