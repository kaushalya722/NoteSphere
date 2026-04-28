import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:notesphere_app/models/note_model.dart';
import 'package:notesphere_app/pages/create_new_note.dart';
import 'package:notesphere_app/pages/home_page.dart';
import 'package:notesphere_app/pages/notes_by_category.dart';
import 'package:notesphere_app/pages/notes_page.dart';
import 'package:notesphere_app/pages/single_note.dart';
import 'package:notesphere_app/pages/todo_page.dart';
import 'package:notesphere_app/pages/update_note_page.dart';

class AppRouter{

  //we are using static because we can access classes without creating object
  static final router = GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(),
    debugLogDiagnostics: true, // we can see routing deteils in debug console when we run the app
    initialLocation: "/",
    routes: [
      //home page
      GoRoute(
        name: "home",
        path: "/",
        builder: (context, state) {
          return HomePage();
        },
        ),

        //notes page
        GoRoute(
          name: "notes",
          path: "/notes",
          builder: (context, state) {
            return NotesPage();
          },
          ),

          //to-do page
          GoRoute(
            name: "to-do",
            path: "/todos",
            builder: (context, state) {
              return TodoPage();
            },
            ),

            //notes by category
            GoRoute(
              name: "category",
              path: "/category",
              builder: (context, state) {
                final String category = state.extra as String;
                return NotesByCategory(category: category);
              },
              ),

              //create new note page
              GoRoute(
                name: "create new",
                path: "/create-note",
                builder: (context, state) {
                  final isNewCategoryPage= state.extra as bool;
                  return CreateNewNotePage(isNewCategory: isNewCategoryPage);
                },
                ),

                // note edit page
                GoRoute(
                name: "edit note",
                path: "/edit-note",
                builder: (context, state) {
                  
                  final Note note = state.extra as Note;
                  return UpdateNote(note: note);
                },
                ),

                //single note page route
                GoRoute(
                name: "single note",
                path: "/single-note",
                builder: (context, state) {
                   final Note note = state.extra as Note;
                   return SingleNotePage(note: note);
                },
                ),
    ],

  );
}