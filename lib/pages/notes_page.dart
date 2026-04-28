import 'package:flutter/material.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:notesphere_app/services/note_services.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/utils/text_styles.dart';
import 'package:notesphere_app/widgets/bottom_sheet.dart';
import 'package:notesphere_app/widgets/note_cards.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final NoteService noteService = NoteService();
  List<Note> allNotes = [];
  Map<String, List<Note>> notesWithCategory = {};

  @override
  void initState() {
    super.initState();
    _checkAndCreateData();
  }

//check weather the user is new
void _checkAndCreateData() async {
  final bool isNewUser =  await noteService.isNewUser();
  //if the user is new create the initial notes
  if(isNewUser){
    await noteService.createInitialNotes();
  }

  //load the notes
  _loadNotes();

}

  //load the notes
  Future<void> _loadNotes() async {
    final List<Note> loadNotes = await noteService.loadNotes();
    final Map<String, List<Note>> notesByCategory = noteService.getNotesByCategoryMap(loadNotes);
    setState(() {
      allNotes = loadNotes;
      notesWithCategory = notesByCategory;
      print(notesWithCategory);
    });
  }

  //open bottom sheet
  void openBottomSheet() {
    showModalBottomSheet(
      barrierColor: Colors.black.withOpacity(0.7),
      context: context, 
      builder: (context) {
        return CategoryInputBottomSheet(
          onNewNote: () {
            Navigator.pop(context);
            AppRouter.router.push("/create-note",
            extra: false,
            );
          },
          onNewCategory: () {
            Navigator.pop(context);
            AppRouter.router.push("/create-note",
            extra: true);
          },

        );
      },);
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
      ),
    floatingActionButton: FloatingActionButton(
      onPressed:openBottomSheet,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(100)
        ),
        side: BorderSide(
          color: AppColors.kWhiteColor,
          width: 2,
        )
      ),
      child: Icon(Icons.add, color: AppColors.kWhiteColor, size: 30,),
      ),
      body: Padding(padding: EdgeInsets.all(AppConstants.kDefaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Notes", style: AppTextStyles.appTitle,),
          const SizedBox(height: 30,),
          allNotes.isEmpty ? SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: Center(
              child: Text("No Notes are available, please click the + button to add a new note.", style: AppTextStyles.appDescriptionStyle,),
            ),
          ) : GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppConstants.kDefaultPadding,
              mainAxisSpacing: AppConstants.kDefaultPadding,
              childAspectRatio: 6/4,
              ),
              itemCount: notesWithCategory.length, 
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  //go to the NotesByCategoryPage
                  AppRouter.router.push("/category",
                  extra: notesWithCategory.keys.elementAt(index),
                  );
                },
                child: NoteCards(
                  noteCategory: notesWithCategory.keys.elementAt(index),
                  noOfNotes: notesWithCategory.values.elementAt(index).length.toString(),
                  
                  
                  ),
              );
            },
            )
        ],
      ),
      ),  
    );
  }
}