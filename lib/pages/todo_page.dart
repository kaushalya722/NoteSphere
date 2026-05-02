import 'package:flutter/material.dart';
import 'package:notesphere_app/helpers/snackbar.dart';
import 'package:notesphere_app/models/todo_model.dart';
import 'package:notesphere_app/services/todo_service.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/utils/text_styles.dart';
import 'package:notesphere_app/widgets/completed_tab.dart';
import 'package:notesphere_app/widgets/todo_tab.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> with SingleTickerProviderStateMixin {

late TabController _tabController;
late List<TodoModel> allTodos = [];
late List<TodoModel> incompletedTodos = [];
late List<TodoModel> completedTodos = [];
TodoServices todoServices = TodoServices();
TextEditingController _taskController = TextEditingController();

@override
void dispose() {
  _tabController.dispose();
  _taskController.dispose();
  super.dispose();
}

@override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _checkIfUserIsNew();
  }


  void _checkIfUserIsNew () async {
    final bool isNewUser = await todoServices.isNewUser();
    if(isNewUser){
      await todoServices.createIntialTodos();
    }
    _loadTodos();
  }
  Future <void> _loadTodos() async{
    final List<TodoModel> loadedTodos = await todoServices.loadTodos();
    setState(() {
      allTodos = loadedTodos;

      //incompleted todos
      incompletedTodos = allTodos.where((todo) => !todo.isDone).toList();

      //completed todos
      completedTodos = allTodos.where((todo) => todo.isDone).toList();
    });
  }

  //method to add task
  void _addTasks() async {
    try{
      if(_taskController.text.isNotEmpty){
      final TodoModel newTodo = TodoModel(
        title: _taskController.text, 
        date: DateTime.now(), 
        time: DateTime.now(), 
        isDone: false,
        );

        await todoServices.addTodos(newTodo);
        setState(() {
          allTodos.add(newTodo);
          incompletedTodos.add(newTodo);
        });
        AppHelpers.showSnackbar(context, "Task Added!");
        Navigator.pop(context);
    }
    }
    catch(err){
      AppHelpers.showSnackbar(context, "Failed to add TAsk!");
      print(err.toString());
    }
  }

  //open message model
  void openMessageModel(BuildContext context) {
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.kCardColor,
          contentPadding: EdgeInsets.zero,
          title: Padding(
            padding: const EdgeInsets.all(20),
            child: Text("Add Task", style: AppTextStyles.appDescriptionStyle.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),),
          ),
          content: Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: _taskController,
              style: TextStyle(color: AppColors.kWhiteColor,fontSize: 20),
              decoration: InputDecoration(
                hintText: "Enter Your Task",
                hintStyle: AppTextStyles.appDescriptionSmallStyle,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                )
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                _addTasks();
              }, 
              style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(
                  AppColors.kFabColor,
                ),
                shape: MaterialStatePropertyAll(
                 RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(100),
                 )
                ),
              ),
            child: Text("Add Task", 
            style: AppTextStyles.appButton,),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              }, 
              style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(
                  AppColors.kCardColor,
                ),
              ),
            child: Text("Cancle", style: AppTextStyles.appButton,))
          ],
        );
      },
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed: () {
          //go to the home page
          AppRouter.router.go("/");
          }, icon: Icon(Icons.arrow_back)),
      
        bottom: TabBar(
          dividerColor: Colors.black12,
          controller: _tabController,
          tabs: [
          Tab(
            child: Text("ToDo", style: AppTextStyles.appDescriptionStyle,),
          ),
          Tab(
            child: Text("Completed", style: AppTextStyles.appDescriptionStyle,),
          )
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
           openMessageModel(context);
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(100),
          ),
          side: BorderSide(
            color: AppColors.kWhiteColor,
            width: 2,
          )
        ),
        child: Icon(Icons.add,
        color: AppColors.kWhiteColor,
        size: 30,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          TodoTab(
            incompletedTodos: incompletedTodos,
            completedTodos: completedTodos,
          ),
          CompletedTab(
            completedTodos: completedTodos,
            incompletedTodos: incompletedTodos,
          ),
        ]
        ),
    );
  }
}