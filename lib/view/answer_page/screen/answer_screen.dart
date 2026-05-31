import 'package:flutter/material.dart';
import 'package:quiz_app/controller/answer_page/answer_screen_controller.dart';
import 'package:quiz_app/core/resources/padding_manager.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/utils.dart';
import '../widget/custom_information_screen.dart';
import '../widget/custom_question_number_answer_page.dart';
import '../widget/custom_status_answer_question_answer_page.dart';

class AnswerScreen extends StatefulWidget {
  const AnswerScreen({super.key});

  @override
  State<AnswerScreen> createState() => _AnswerScreenState();
}

class _AnswerScreenState extends State<AnswerScreen> {
  late AnswerPageController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnswerPageController();
  }

  @override
  Widget build(BuildContext context) {
    //todo error
    var studentAnswers = ModalRoute.of(context)!.settings.arguments ;
    controller.getStudentAnswer(studentAnswers as Map );
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton(onPressed: () {
                controller.printList();
              }, child: Text("enter")),
              CustomInformationStudent(
                grade: 'Grade :  3 / 5 ',
                name: controller.studentAnswer[Utils.name],
              ),
              SizedBox(height: HeightManager.h6),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: PaddingManager.p20,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomQuestionNumberAnswerPage(order: 1),
                      CustomStatusAnswerQuestionAnswerPage(),
                    ],
                  ),
                ),
                separatorBuilder: (context, index) =>
                    SizedBox(height: HeightManager.h20),
                itemCount: controller.studentAnswer[Utils.listCorrectAnswer].length,
              ),
              const SizedBox(height: HeightManager.h20),
            ],
          ),
        ),
      ),
    );
  }
}