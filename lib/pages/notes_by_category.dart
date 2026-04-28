import 'package:flutter/material.dart';
import 'package:notesphere_app/helpers/snackbar.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:notesphere_app/services/note_services.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/utils/text_styles.dart';
import 'package:notesphere_app/widgets/notes_by_category_card.dart';

class NotesByCategory extends StatefulWidget {

  final String category;

  const NotesByCategory({super.key, required this.category});

  @override
  State<NotesByCategory> createState() => _NotesByCategoryState();
}

class _NotesByCategoryState extends State<NotesByCategory> {

  final NoteService noteService = NoteService();
  List<Note> noteList = [];
  @override
  void initState() {
    super.initState();
    _loadNotesByCategory();
    
  }

//load all notes by category
Future <void> _loadNotesByCategory() async {
    noteList = await noteService.getNotesByCategoryName(widget.category);
    setState(() {
      print(noteList.length);
    });
  
}
//edit note
void _editNote(Note note){
  //navigate to the edit note page
  AppRouter.router.push("/edit-note", extra: note);
}

//remove note
Future <void> _removeNote(String id) async{
  try{
    await noteService.deleteNote(id);
    if(context.mounted){
        AppHelpers.showSnackbar(context, "Note deleted successfully!");
    }
   
  }catch(error){
    print(error.toString());
    AppHelpers.showSnackbar(context, "Failed to delete note!");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed: (){
             //go to the notes page
             AppRouter.router.push("/notes");
        }, 
        icon: Icon(Icons.arrow_back)),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: AppConstants.kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            Text(widget.category, style: AppTextStyles.appTitle,),
            SizedBox(height: 30,),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppConstants.kDefaultPadding,
                mainAxisSpacing: AppConstants.kDefaultPadding,
                childAspectRatio: 7/11
                
                ), 
              itemCount: noteList.length,
              itemBuilder: (context, index) {
                return NoteCategoryCard(
                  noteTitle: noteList[index].title, 
                  noteContet: noteList[index].content, 
                  removeNotes: () async {
                    await _removeNote(noteList[index].id);
                    setState(() {
                      noteList.removeAt(index);
                    });
                  }, 
                  editNotes: () async {
                    _editNote(noteList[index]);
                  },
                  viewSingleNotePage: () async {
                    AppRouter.router.push("/single-note", extra: noteList[index]);
                  },
                  );

                  
              },)
          ],

        ),
        ),
      ),
    );
  }
}