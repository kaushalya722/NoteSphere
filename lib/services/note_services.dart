import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:uuid/uuid.dart';

class NoteService {
  List<Note> allNotes = [
     Note(
      id: const Uuid().v4(),
      title: "Meeting Notes", 
      category: "Work", 
      content: "Discussed project deadlines and deliverables. Assigned tasks to team members and set up follow-up meetings to track progress.", 
      date: DateTime.now()
      ),
      Note(
      id: const Uuid().v4(),
      title: "Grocery List",
      category: "Personal",
      content:
          "Bought milk, eggs, bread, fruits, and vegetables from the local grocery store. Also added some snacks for the week.",
      date: DateTime.now(),
    ),
    Note(
      id: const Uuid().v4(),
      title: "Book Recommendations",
      category: "Hobby",
      content:
          "Recently read 'Sapiens' by Yuval Noah Harari, which offered fascinating insights into the history of humankind. Also enjoyed 'Atomic Habits' by James Clear, a practical guide to building good habits and breaking bad ones.",
      date: DateTime.now(),
    ),
  ];

  // Create the database reference for notes
  final _myBox = Hive.box("notes");


  //check weather the user is new user
  Future<bool> isNewUser() async {
    return _myBox.isEmpty;
  }

  // Method to create the initial notes if the box is empty
  Future<void> createInitialNotes() async {
    if (_myBox.isEmpty) {
      await _myBox.put("notes", allNotes);
    }
  }

//Method to lode the notes
Future<List<Note>> loadNotes() async{
  final dynamic notes = _myBox.get("notes");

  if(notes != null && notes is List<dynamic>){
    return notes.cast<Note>().toList();
  }
  return [];
}

//method to add a new note
Future <void> addNotes(Note note) async {
  try{
    final dynamic allNotes = await _myBox.get("notes");
  allNotes.add(note);
  await _myBox.put("notes", allNotes);
  }catch(err){
    print(err.toString());
  }

}

//loop through all notes and create an object where the key is the category and the value is the notes in that category
Map< String, List<Note>> getNotesByCategoryMap(List<Note> allNotes) {
   
   final Map<String, List<Note>> notesByCategory = {};

   for(final note in allNotes){
    if(notesByCategory.containsKey(note.category)) {
      notesByCategory[note.category]!.add(note);
    }else{
      notesByCategory[note.category] = [note];
    }
   }
   return notesByCategory;
}

//methods to get the notes according to the category
Future<List<Note>> getNotesByCategoryName(String category) async {
  final dynamic allNotes = await _myBox.get("notes");
  final List<Note> notes = [];

  for(final note in allNotes) {
    if(note.category == category) {
      notes.add(note);
    }
  }
  return notes;
}

//method to edit the notes
Future<void> editNotes(Note note) async {
  try{
    final dynamic allNotes = await _myBox.get("notes");
    final int index = allNotes.indexWhere((element) => element.id == note.id);

    allNotes[index] = note;
    await _myBox.put("notes", allNotes);
  }catch(error){
    print(error.toString());
  }
}

//method to delete notes
Future <void> deleteNote(String noteId)async {

  try{
    //get all notes
    final dynamic allNotes = await _myBox.get("notes");
    //remove note that equals to noteId
    allNotes.removeWhere((element) => element.id == noteId);
    //store rest of notes
    await _myBox.put("notes", allNotes);
  }catch(err){
    print(err.toString());
  }

}

//method to get all the categories
Future<List<String>> getAllCategories() async {
  final List<String> categories = [];

  final dynamic allNotes = await _myBox.get("notes");
  for(final note in allNotes){
    if(!categories.contains(note.category)){
      categories.add(note.category);
    }
  }
  return categories;
}
}