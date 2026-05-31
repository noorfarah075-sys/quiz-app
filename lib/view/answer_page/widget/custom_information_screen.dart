import 'package:flutter/material.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_manager.dart';

class CustomInformationStudent extends StatelessWidget {
  const CustomInformationStudent({
    super.key, required this.grade, required this.name,
  });
  final String grade;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: PaddingManager.p20,vertical: PaddingManager.p16),
      margin:EdgeInsets.only(left:PaddingManager.p16 ,bottom:PaddingManager.p39 ,top:PaddingManager.p39 ,right:PaddingManager.p16 ) ,
      alignment: Alignment.centerLeft,
      width: double.infinity,
      // height: HeightManager.h229,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(RadiusValuesManager.r20),
        color: ColorsManager.white,
        boxShadow: const [
          BoxShadow(
            color: ColorsManager.black,
            offset: Offset(0, 5),
            blurStyle: BlurStyle.outer,
            blurRadius: 5,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Name : $name",
            style: TextStyle(
                color: ColorsManager.primaryColor,
                fontFamily: FontsManagers.montserrat,
                fontSize: FontSizeManagers.f20,
                fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height :HeightManager.h10),
          Text(
            grade,
            style: TextStyle(
                color: ColorsManager.primaryColor,
                fontFamily: FontsManagers.montserrat,
                fontSize: FontSizeManagers.f18,
                fontWeight: FontWeight.w600

            ),
          ),
        ],
      ),

    );
  }
}