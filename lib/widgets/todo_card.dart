import 'package:flutter/material.dart';
import 'package:notesphere_app/models/todo_model.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/text_styles.dart';

class ToDoCard extends StatefulWidget {
  final TodoModel todo;
  final bool isCompleted;
  final Function() onCheckBoxChecked;

  const ToDoCard({
    super.key, 
    required this.todo, 
    required this.isCompleted, 
    required this.onCheckBoxChecked
    });

  @override
  State<ToDoCard> createState() => _ToDoCardState();
}

class _ToDoCardState extends State<ToDoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: AppColors.kCardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        title: Text(widget.todo.title, style: AppTextStyles.appDescriptionStyle,),
        subtitle: Row(
          children: [
            Text("${widget.todo.date.day}/${widget.todo.date.month}/${widget.todo.date.year}", 
            style: AppTextStyles.appDescriptionSmallStyle.copyWith(
              color: AppColors.kWhiteColor.withOpacity(0.5),
            ),),
            SizedBox(width: 10,),
            Text("${widget.todo.time.hour} :${widget.todo.time.minute}", 
            style: AppTextStyles.appDescriptionSmallStyle.copyWith(
              color: AppColors.kWhiteColor.withOpacity(0.5),
            ),),
            
          ],
        ),
        trailing: Checkbox(
          onChanged: (value) => widget.onCheckBoxChecked(),
          value: widget.isCompleted, 
         ),
      ),
    );
  }
}