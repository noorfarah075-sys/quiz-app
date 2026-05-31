import 'package:flutter/material.dart';
import 'package:multiple_stream_builder/multiple_stream_builder.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';

class CustomCirclePresentIndicatorQuizPage extends StatelessWidget {
  const CustomCirclePresentIndicatorQuizPage({
    super.key,
    required this.outPutStreamTime,
    required this.outPutAnimationProgress,
  });

  final Stream<int> outPutStreamTime;
  final Stream<double> outPutAnimationProgress;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: ColorsManager.white,
      radius: 45,
      child: StreamBuilder2(
        streams: StreamTuple2(outPutAnimationProgress, outPutStreamTime),
        builder: (context, snapshots) => CircularPercentIndicator(

          circularStrokeCap: CircularStrokeCap.round,
          restartAnimation: true,
          backgroundColor: ColorsManager.lightPurple,
          animationDuration: 30000,
          radius: 45.0,
          lineWidth: 8.0,
          percent: snapshots.snapshot1.data==null?0:snapshots.snapshot1.data!,
          center: Text(
            snapshots.snapshot2.data == null ? "0" : snapshots.snapshot2.data.toString(),
            style: TextStyle(
              fontFamily: FontsManagers.ballo2,
              fontSize: FontSizeManagers.f25,
              color: ColorsManager.darkGreen,
            ),
          ),
          progressColor: ColorsManager.primaryColor,
        ),
      ),
    );
  }
}