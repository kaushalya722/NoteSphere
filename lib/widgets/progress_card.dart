import 'package:flutter/material.dart';
import 'package:notesphere_app/utils/colors.dart';
import 'package:notesphere_app/utils/constants.dart';
import 'package:notesphere_app/utils/text_styles.dart';

class ProgressCard extends StatefulWidget {
  final int completedTask;
  final int totalTask;

  const ProgressCard({super.key, required this.completedTask, required this.totalTask});

  @override
  State<ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<ProgressCard> {
  @override
  Widget build(BuildContext context) {

   //calculation for the completion precentage
   double completionPrecentage = widget.totalTask != 0 
   ? (widget.completedTask / widget.totalTask) * 100 : 0;

    return Container(
      padding: EdgeInsets.all(AppConstants.kDefaultPadding),
      decoration: BoxDecoration(
        color: AppColors.kCardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Today's Progress", style: AppTextStyles.subTitle,),
              const SizedBox(height: 8,),

              SizedBox(
                width: MediaQuery.of(context).size.width * 0.65,
                child: Text("You have completed ${widget.completedTask} out of ${widget.totalTask} tasks, \nkeep up the progress!", style: AppTextStyles.appDescriptionSmallStyle.copyWith(
                  color: AppColors.kWhiteColor.withOpacity(0.5),
                ),),
              ),
            ],
          ),

          Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.width * 0.19,
                width: MediaQuery.of(context).size.width * 0.19,
                decoration: BoxDecoration(
                  gradient: AppColors().kPrimaryGradient,
                  borderRadius: BorderRadius.circular(100)
                ),
              ),
               Positioned.fill(
                child: Center(
                  child: Text("$completionPrecentage%", style: AppTextStyles.subTitle.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),))
                ), 
            ],
          ),
        ],
      ),
    );
  }
}
//copyWith() - there is a folder called utils, in this some files. there are colors, text_styles and theme_data etc. In those files there are many propertise(fontWeight, color, fontSize). We assigned data in that propertise. when we use that propertise with data for a text or container or any widgets, we want to assign a different data accept in model's propertise data. in that case we use copyWith() and say what we want to change,
//ex.
//in utils > text_styles.dart , there is a class. in that class

  //subtitle style
  // static TextStyle subTitle = TextStyle(
  //   fontSize: 24,
  //   color: AppColors.kWhiteColor,
  //   fontWeight: FontWeight.w500,
  // );

  //but i want fontWeight: FontWeight.bold, So i used, 

  // style: AppTextStyles.subTitle.copyWith(
  //                   fontWeight: FontWeight.bold,)
