import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/text_styles.dart';

class SingleNotePage extends StatefulWidget {
  final Note note;
  
  const SingleNotePage({super.key, required this.note});

  @override
  State<SingleNotePage> createState() => _SingleNotePageState();
}

class _SingleNotePageState extends State<SingleNotePage> {
  @override
  Widget build(BuildContext context) {

    //formatted date
    final formatedDate = DateFormat.yMMMd().format(widget.note.date);
    return Scaffold(
      appBar: AppBar(
        title: Text("Note"),
      ),
      body: Padding(
        padding: EdgeInsets.all(AppConstants.kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
            Text(widget.note.title, style: AppTextStyles.appTitle,),
            SizedBox(height: 5,),
            Text(widget.note.category, style: AppTextStyles.appButton.copyWith(
              color: AppColors.kWhiteColor.withOpacity(0.3),
            )
            ),
            SizedBox(height: 2,),
            Text(formatedDate, style: AppTextStyles.appDescriptionSmallStyle.copyWith(
              color: AppColors.kFabColor,
            ),),
            SizedBox(height: 20,),
            Text(widget.note.content, style: AppTextStyles.appDescriptionStyle.copyWith(
              color: AppColors.kWhiteColor.withOpacity(0.3),
            ),),
          ],
        ),
        ),
    );
  }
}