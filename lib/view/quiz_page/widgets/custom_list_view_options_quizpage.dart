import 'package:flutter/material.dart';
import 'package:multiple_stream_builder/multiple_stream_builder.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/utils.dart';
import 'custom_item_radio_quiz_page.dart';

class CustomListViewOptionsQuizPage extends StatelessWidget {
  const CustomListViewOptionsQuizPage({
    super.key,
    required this.outPutDateGroupValueRatio,
    required this.onTap,
    required this.outPutStreamQuestion,
  });

  final Stream<int> outPutStreamQuestion;
  final Stream<int> outPutDateGroupValueRatio;
  final void Function(int indexValue) onTap;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder2<int,int>(
      streams: StreamTuple2(outPutStreamQuestion, outPutDateGroupValueRatio),
      builder: (context, snapshots) => ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => CustomItemRadioQuizPage(
          onTap: () {
            onTap(index);
          },
          isSelected: snapshots.snapshot2.data == null
              ? false
              : snapshots.snapshot2.data == index
              ? true
              : false,
          option: Utils
              .questionList[snapshots.snapshot1.data == null
              ? 0
              : snapshots.snapshot1.data!]
              .ListAnswers[index],
        ),
        separatorBuilder: (context, index) =>
            SizedBox(height: HeightManager.h25),
        itemCount: Utils
            .questionList[snapshots.snapshot1.data == null ? 0 : snapshots.snapshot1.data!]
            .ListAnswers
            .length,

      ),
    );
  }
}