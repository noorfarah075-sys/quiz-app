import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/core/resources/font_manager.dart';
import 'package:quiz_app/core/resources/padding_manager.dart';
import 'package:quiz_app/core/resources/width_manager.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/radius_manager.dart';

class CustomStatusAnswerQuestionAnswerPage extends StatelessWidget {
  const CustomStatusAnswerQuestionAnswerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: PaddingManager.p10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(RadiusValuesManager.r20),
            bottomRight: Radius.circular(RadiusValuesManager.r20),
            bottomLeft: Radius.circular(RadiusValuesManager.r20),
          ),
          color: ColorsManager.green,
          boxShadow: const [
            BoxShadow(
              color: ColorsManager.black,
              offset: Offset(0, 10),
              blurStyle: BlurStyle.outer,
              blurRadius: 10,
              spreadRadius: -10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: PaddingManager.p10,
                vertical: PaddingManager.p8,
              ),
              child: Text(
                "In what year did the United States host the FIFA World Cup for the first time?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsManagers.ballo2,
                  fontSize: FontSizeManagers.f18,
                  color: ColorsManager.white,
                ),
              ),
            ),
            Divider(),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: PaddingManager.p20,
                vertical: PaddingManager.p16,
              ),
              padding: EdgeInsetsGeometry.symmetric(
                vertical: PaddingManager.p6,
                horizontal: PaddingManager.p12,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(RadiusValuesManager.r20),
                ),
                color: ColorsManager.white,
                boxShadow: [
                  const BoxShadow(
                    color: ColorsManager.black,
                    offset: Offset(0, 10),
                    blurStyle: BlurStyle.outer,
                    blurRadius: 10,
                    spreadRadius: -10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.check_mark_circled_solid,
                    color: ColorsManager.primaryColor,
                    size: FontSizeManagers.f30,
                  ),
                  SizedBox(width: WidthManagers.w4),
                  Expanded(child: Text("1968", textAlign: TextAlign.center,style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontFamily: FontsManagers.ballo2,
                    fontSize: FontSizeManagers.f18,
                    color: ColorsManager.primaryColor,
                  ),)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}