import 'package:flutter/material.dart';
import 'package:quiz_app/controller/quiz_page/quiz_page_controller.dart';
import 'package:quiz_app/core/resources/color_manager.dart';
import 'package:quiz_app/core/resources/font_manager.dart';
import 'package:quiz_app/core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/resources/radius_manager.dart';
import '../../../core/resources/utils.dart';
import '../widgets/custom_appbar_quiz_screen.dart';
import '../widgets/custom_circle_present_indicator_quizpage.dart';
import '../widgets/custom_list_view_options_quizpage.dart';
import '../widgets/custom_question_title_quizpage.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage>
    with SingleTickerProviderStateMixin {
  late QuizPageController _quizPageController;

  @override
  void initState() {
    _quizPageController = QuizPageController(this, context);

    _quizPageController.forwardAnimation();
    _quizPageController.restartAnimation();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _quizPageController.onDispose();
  }

  @override
  Widget build(BuildContext context) {
    String name = ModalRoute.of(context)!.settings.arguments as String;
    _quizPageController.addName(name);
    //todo error
    return Scaffold(
      appBar: CustomAppBarQuizScreen(
        textQuestionStream: _quizPageController.outputStreamQuestionNow,
        onTap: () {
          Navigator.of(context).canPop;
        },
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: PaddingManager.p24),
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                SizedBox(height: HeightManager.h88),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CustomQuestionTitleQuizPage(
                      outPutStreamQuestionTitle:
                      _quizPageController.outPutStreamQuestion,
                    ),
                    Positioned(
                      right: 0,
                      left: 0,
                      top: -55,

                      child: CustomCirclePresentIndicatorQuizPage(
                        outPutStreamTime: _quizPageController.outputStreamTime,
                        outPutAnimationProgress:
                        _quizPageController.outPutAnimationProgress,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: HeightManager.h70),
                CustomListViewOptionsQuizPage(
                  outPutDateGroupValueRatio:
                  _quizPageController.outputDataControllerGroupValueIndex,
                  onTap: _quizPageController.onTapItemRadio,
                  outPutStreamQuestion:
                  _quizPageController.outPutStreamQuestion,
                ),

                SizedBox(height: HeightManager.h40),
                Padding(
                  padding: EdgeInsetsGeometry.only(bottom: PaddingManager.p25),
                  child: InkWell(
                    onTap: () {
                      _quizPageController.nextQuestion();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: double.infinity,
                      height: HeightManager.h60,
                      decoration: BoxDecoration(
                        color: ColorsManager.primaryColor,
                        borderRadius: BorderRadius.circular(
                          RadiusValuesManager.r20,
                        ),
                      ),
                      child: Text(
                        Utils.next,
                        style: TextStyle(
                          fontFamily: FontsManagers.ballo2,
                          fontSize: FontSizeManagers.f25,
                          fontWeight: FontWeight.w400,
                          color: ColorsManager.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: ColorsManager.backgroundColor,
    );
  }
}