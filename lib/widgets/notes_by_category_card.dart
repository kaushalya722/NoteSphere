import 'package:flutter/material.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/text_styles.dart';

class NoteCategoryCard extends StatefulWidget {

final String noteTitle;
final String noteContet;

final Future Function() removeNotes;
final Future Function() editNotes;
final Future Function() viewSingleNotePage;

  const NoteCategoryCard({
    super.key, 
    required this.noteTitle, 
    required this.noteContet, 
    required this.removeNotes, 
    required this.editNotes, 
    required this.viewSingleNotePage,
    
    });

  @override
  State<NoteCategoryCard> createState() => _NoteCategoryCardState();
}

class _NoteCategoryCardState extends State<NoteCategoryCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.kCardColor,
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: widget.editNotes, 
                  icon: Icon(Icons.edit_outlined,
                  color: AppColors.kWhiteColor.withOpacity(0.5,),
                  size: 25,
                  )
                  ),
                   SizedBox(width: 10,),
                IconButton(
                  onPressed: widget.removeNotes, 
                  icon: Icon(Icons.delete_outlined,
                  color: AppColors.kWhiteColor.withOpacity(0.5,),
                  size: 25,
                  )
                  ),
              ],
             ),
             GestureDetector(
              onTap: widget.viewSingleNotePage,
               child: Column(
                 children: [
                   Text(widget.noteTitle, style: 
                   AppTextStyles.subTitle, 
                   maxLines: 1, 
                   overflow: TextOverflow.ellipsis,
                   ),
                   Text(widget.noteContet, style: 
                   AppTextStyles.appDescriptionSmallStyle.copyWith(
                    color: AppColors.kWhiteColor.withOpacity(0.5),
                   ),
                   maxLines: 6,
                   overflow: TextOverflow.ellipsis,
                   textAlign: TextAlign.left,),
                 ],
               ),
             ),
          ],
        ),
        ),
        
    );
  }
}