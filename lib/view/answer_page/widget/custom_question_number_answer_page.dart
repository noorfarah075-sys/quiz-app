import 'package:flutter/material.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_manager.dart';
import '../../../core/resources/width_manager.dart';

class CustomQuestionNumberAnswerPage extends StatelessWidget {
  const CustomQuestionNumberAnswerPage({
    super.key, required this.order,
  });
  final int order;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsetsGeometry.symmetric(horizontal: PaddingManager.p5,vertical: PaddingManager.p5),
        alignment: Alignment.center,
        width: WidthManagers.w58,
        height: HeightManager.h36,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(RadiusValuesManager.r20),
            topLeft: Radius.circular(RadiusValuesManager.r20),
            bottomRight: Radius.circular(RadiusValuesManager.r20),
            // topRight: Radius.circular(RadiusValuesManager.r20),
          ),
          boxShadow: const [
            BoxShadow(
              color: ColorsManager.black,
              offset: Offset(0, 10),
              blurStyle: BlurStyle.outer,
              blurRadius: 10,
              spreadRadius: -10,
            ),
          ],
          color: ColorsManager.green,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$order",
              style: TextStyle(
                color: ColorsManager.white,
                fontFamily: FontsManagers.ballo2,
                fontSize: FontSizeManagers.f17,

              ),
            ),
          ],
        )
    );
  }
}