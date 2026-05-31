import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/core/resources/routes_manager.dart';
import '../../core/resources/utils.dart';

class QuizPageController {
  int groupValueIndex = -1;
  int countQuestion = 0;
  int questionNow = 0;

  //options Stream
  late StreamController<int> streamControllerGroupValueIndex;
  late Sink<int> inputDataGroupValueIndex;
  late Stream<int> outputDataControllerGroupValueIndex;

  //button Stream
  late StreamController<bool> streamControllerButtonStatus;
  bool isNextActive = false;
  late Sink<bool> inputDataButtonStatus;
  late Stream<bool> isActiveOutputStream;

  //time Stream
  late StreamController<int> streamControllerTime;
  late Sink<int> inputDataTime;
  late Stream<int> outputStreamTime;

  //title Stream
  late StreamController<int> streamControllerQuestion;
  late Sink<int> inPutStreamQuestion;
  late Stream<int> outPutStreamQuestion;

  //animation stream
  late StreamController<double> streamControllerAnimationProgress;
  late Sink<double> inputAnimationProgress;
  late Stream<double> outPutAnimationProgress;

  // number of question stream
  late StreamController<String> streamControllerQuestionNow;
  late Sink<String> inputDataQuestionNow;
  late Stream<String> outputStreamQuestionNow;

  //variables
  int secondTimeCounterNow = 0;
  List<int> listCorrectAnswer = [];
  late AnimationController animationController;
  double animationProgressPresent = 0.0;
  Tween<double> tween = Tween(begin: 0.0, end: 1.0);
  late BuildContext _context;
  String _name = "";

  QuizPageController(
      SingleTickerProviderStateMixin vsync,
      BuildContext context,
      ) {
    _context = context;
    animationController = AnimationController(
      vsync: vsync,
      duration: const Duration(seconds: 31),
    );

    countQuestion = Utils.questionList.length;
    streamControllerGroupValueIndex = StreamController();
    inputDataGroupValueIndex = streamControllerGroupValueIndex.sink;
    outputDataControllerGroupValueIndex = streamControllerGroupValueIndex.stream
        .asBroadcastStream();
    inputDataGroupValueIndex.add(groupValueIndex);
    // button Stream
    streamControllerButtonStatus = StreamController();
    inputDataButtonStatus = streamControllerButtonStatus.sink;
    isActiveOutputStream = streamControllerButtonStatus.stream
        .asBroadcastStream();
    inputDataButtonStatus.add(isNextActive);
    //time Stream
    streamControllerTime = StreamController();
    inputDataTime = streamControllerTime.sink;
    outputStreamTime = streamControllerTime.stream.asBroadcastStream();
    inputDataTime.add(secondTimeCounterNow);

    //title Stream
    streamControllerQuestion = StreamController();
    inPutStreamQuestion = streamControllerQuestion.sink;
    outPutStreamQuestion = streamControllerQuestion.stream.asBroadcastStream();
    inPutStreamQuestion.add(questionNow);
    //animation stream
    streamControllerAnimationProgress = StreamController();
    inputAnimationProgress = streamControllerAnimationProgress.sink;
    outPutAnimationProgress = streamControllerAnimationProgress.stream
        .asBroadcastStream();
    inputAnimationProgress.add(animationProgressPresent);
    //question now
    streamControllerQuestionNow = StreamController();
    inputDataQuestionNow = streamControllerQuestionNow.sink;
    outputStreamQuestionNow = streamControllerQuestionNow.stream
        .asBroadcastStream();
    inputDataQuestionNow.add("${questionNow + 1}/$countQuestion");

    makeCounter();
  }

  //forward animation
  void forwardAnimation() {
    animationController.reset();
    animationController.forward();
    animationController.addListener(() {
      animationProgressPresent = tween.evaluate(animationController);
      inputDataTime.add((animationProgressPresent * 31).toInt());
      inputAnimationProgress.add(animationProgressPresent);
    });
  }

  // add name
  void addName(String name) {
    _name = name;
  }

  //restart animation
  void restartAnimation() {
    animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        nextQuestion();
      }
    });
  }

  void makeCounter() {
    forwardAnimation();
    inputDataTime.add((animationProgressPresent * 31).toInt());
  }

  void goToAnswerScreen() {

    Navigator.pushNamed(
      _context,
      RoutesName.answerScreenRoute,
      arguments: {
        Utils.name: _name,
        Utils.listCorrectAnswer: listCorrectAnswer,
      },
    );
  }

  void nextQuestion() {
    if (questionNow == listCorrectAnswer.length) {
      listCorrectAnswer.add(groupValueIndex);
    } else {
      listCorrectAnswer[questionNow] = groupValueIndex;
    }
    groupValueIndex = -1;
    inputDataGroupValueIndex.add(groupValueIndex);
    if (questionNow >= Utils.questionList.length - 1) {
      // inputAnimationProgress.add(animationProgressPresent);
      goToAnswerScreen();
    } else {
      questionNow++;
      makeCounter();
    }
    inPutStreamQuestion.add(questionNow);
    inputDataQuestionNow.add("${questionNow + 1}/$countQuestion");
  }

  void onTapItemRadio(int index) {
    groupValueIndex = index;
    if (questionNow == listCorrectAnswer.length) {
      listCorrectAnswer.add(groupValueIndex);
    } else {
      listCorrectAnswer[questionNow] = groupValueIndex;
    }
    inputDataGroupValueIndex.add(groupValueIndex);
    if (groupValueIndex != -1) {
      isNextActive = true;
    } else {
      isNextActive = false;
    }
    inputDataButtonStatus.add(isNextActive);
  }

  onDispose() {
    //stream 1
    streamControllerGroupValueIndex.close();
    inputDataGroupValueIndex.close();
    //stream 2
    streamControllerTime.close();
    inputDataTime.close();
    //stream 3
    streamControllerButtonStatus.close();
    inputDataButtonStatus.close();
    //stream 4
    streamControllerQuestion.close();
    inPutStreamQuestion.close();
    //stream 5
    streamControllerAnimationProgress.close();
    inputAnimationProgress.close();
    // stream 6
    inputDataQuestionNow.close();
    streamControllerQuestionNow.close();
  }
}