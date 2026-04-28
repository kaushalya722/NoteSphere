import 'package:flutter/material.dart';
import 'package:notesphere_app/pages/notes_page.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/utils/text_styles.dart';
import 'package:notesphere_app/widgets/notes_todo_card.dart';
import 'package:notesphere_app/widgets/progress_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("NoteSphere", style: AppTextStyles.appTitle,),
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(height: AppConstants.kDefaultPadding,),
            ProgressCard(
              completedTask: 2,
              totalTask: 5,
            ),
            SizedBox(height: AppConstants.kDefaultPadding * 1.5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    //go to the notes page
                    AppRouter.router.push("/notes");
                  },
                  child: NotesTodoCard(
                    title: "Notes", 
                    description: "3 Notes", 
                    icon: Icons.bookmark_add_outlined
                    ),
                ),
                  GestureDetector(
                    onTap: () {
                      //go to to-do page
                      AppRouter.router.push("/todos");// use push for get back arrow
                    },
                    child: NotesTodoCard(
                    title: "To-Do List", 
                    description: "3 Tasks", 
                    icon: Icons.today_outlined
                    ),
                  ),
                 
              ],
            ),
             SizedBox(height: AppConstants.kDefaultPadding * 1.5,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Today's Progress", style: AppTextStyles.subTitle,),
                      Text("See All", style: AppTextStyles.appButton,)
                    ],
                  ),
          
          ],
        ),
      ),
    );
  }
}