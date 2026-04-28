import 'package:flutter/material.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/text_styles.dart';

class AppHelpers {
   static void showSnackbar(BuildContext context, String message){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.kFabColor,
        content: Text(message, 
        style: AppTextStyles.appButton,),
        duration: Duration(seconds: 2),
      ),
    );
   }
}