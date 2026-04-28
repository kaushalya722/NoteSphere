import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesphere_app/helpers/snackbar.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:notesphere_app/services/note_services.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/router.dart';
import 'package:notesphere_app/utils/text_styles.dart';
import 'package:uuid/uuid.dart';

class CreateNewNotePage extends StatefulWidget {
  final bool isNewCategory;

  const CreateNewNotePage({super.key, required this.isNewCategory});

  @override
  State<CreateNewNotePage> createState() => _CreateNewNotePageState();
}

class _CreateNewNotePageState extends State<CreateNewNotePage> {

List<String> categories = [];
final NoteService noteService = NoteService();

final _formKey = GlobalKey<FormState>();
final TextEditingController _noteTitleController = TextEditingController();
final TextEditingController _noteContentController = TextEditingController();
final TextEditingController _noteCategoryController = TextEditingController();
String category = "";

@override
void dispose() {
  _noteTitleController.dispose();
  _noteContentController.dispose();
  _noteCategoryController.dispose();
  super.dispose();
}

Future _loadCategories() async {
  categories = await noteService.getAllCategories();
  setState(() {
    
  });
}

@override
  void initState() {
    _loadCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Note", style: AppTextStyles.subTitle,),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30,),
            Container(
              margin: EdgeInsets.symmetric(horizontal: AppConstants.kDefaultPadding /2),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [

                    //drop down
                    widget.isNewCategory ? Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                    
                      ),
                      child: TextFormField(
                        controller: _noteCategoryController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Please enter a category";
                          }
                          return null;
                        },
                        style: TextStyle(
                        color: AppColors.kWhiteColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w500
                      ),
                      decoration: InputDecoration(
                        hintText: "New Category",
                        hintStyle: TextStyle(
                          color: AppColors.kWhiteColor.withOpacity(0.5),
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                          fontFamily: GoogleFonts.dmSans().fontFamily,
                        ),
                        //for the outline border
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: AppColors.kWhiteColor.withOpacity(0.1),
                            width: 2,
                          ),
                        ),
                        //for the outline border while typing
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: AppColors.kWhiteColor,
                            width: 2,
                          )
                        )
                      ),
                      ),
                    ) :
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: DropdownButtonFormField<String>(
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Please select a category";
                          }
                          return null;
                        },

                        style: TextStyle(
                          color: AppColors.kWhiteColor,
                          fontFamily: GoogleFonts.dmSans().fontFamily,
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                        ),
                        isExpanded: false,
                        hint: Text("category"),
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: AppColors.kWhiteColor.withOpacity(0.1),
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppConstants.kDefaultPadding),
                            borderSide: BorderSide(
                              color: AppColors.kWhiteColor,
                              width: 1
                            ),
                          ),
                        ),
                        items: categories.map((String category) {
                          return DropdownMenuItem<String>(
                            alignment: AlignmentGeometry.centerLeft,
                            value: category,
                            child: Text(category, style: AppTextStyles.appButton,)
                            );
                        }).toList(), 
                        onChanged: (String ? value) {
                          setState(() {
                            category = value!;
                          });
                        },
                        ) ,
                    ),
                    SizedBox(height: 10,),
                    // title feild
                    TextFormField(
                      controller: _noteTitleController,
                      validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Please enter a title";
                          }
                          return null;
                        },
                      maxLines: 2,
                      style: TextStyle(
                        color: AppColors.kWhiteColor,
                        fontSize: 30
                      ),
                      decoration: InputDecoration(
                        hintText: "Note Title",
                        hintStyle: TextStyle(
                          color: AppColors.kWhiteColor.withOpacity(0.5),
                          fontSize: 32,
      

                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: _noteContentController,
                      validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Please enter your content";
                          }
                          return null;
                        },
                      maxLines: 12,
                      style: TextStyle(
                        color: AppColors.kWhiteColor,
                        fontSize: 20
                      ),
                      decoration: InputDecoration(
                        hintText: "Note Content",
                        hintStyle: TextStyle(
                          color: AppColors.kWhiteColor.withOpacity(0.5),
                          fontSize: 20,
      

                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    SizedBox(height: 10,),
                    Divider(color: AppColors.kWhiteColor.withOpacity(0.2),
                    thickness: 1,
                    ),
                    SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStatePropertyAll(
                              AppColors.kFabColor,
                            )
                          ),
                          onPressed: (){
                            //save the note
                            if(_formKey.currentState!.validate()){
                              try{
                                noteService.addNotes(
                                  Note(
                                    title: _noteTitleController.text, 
                                    category: widget.isNewCategory ? _noteCategoryController.text : category, 
                                    content: _noteContentController.text, 
                                    date: DateTime.now(),
                                    id: const Uuid().v4(),
                                    )
                                );
                                AppHelpers.showSnackbar(
                                  context, "Note saved successfully!");

                                  _noteContentController.clear();
                                  _noteTitleController.clear();
                                  AppRouter.router.push("/notes");
                              }catch(err){
                                print(err.toString());
                                AppHelpers.showSnackbar(
                                  context, "Failed to save Notes!");
                              }
                            }
                          }, 
                          child: Padding(
                            padding: EdgeInsets.all(10),
                             child: Text("Save Note", style: AppTextStyles.appButton,),
                            ),),
                      ],
                    ),
                  ],
                ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}