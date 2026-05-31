import 'package:quiz_app/model/quiz_screen_model.dart';
import '../../model/onbourding_pages_model.dart';
import 'assets_value_manager.dart';

class Utils {
  Utils._();

  static const String synonymsForQUIZ = "Synonyms for QUIZ";
  static const String name = "name";
  static const String listCorrectAnswer = "listCorrectAnswer";
  static const String ktasneem = "listCorrectAnswer";
  static const String previous = "Previous";
  static const String q = "Q";
  static const String skip = "Skip";
  static const next = "Next";
  static const String antonymsOfQUIZ = "Antonyms of QUIZ";
  static const String antonymsOfQUIZDescription =
      "Sunt in culpa qui officia deserunt mollit anim idest laborum";
  static const String enterYourName = "Enter your name";
  static const String coolQuiz = "Cool Quiz";
  static const String start = "Start";
  static const String coolQuizDescription =
      "Culpa qui officia deserunt mollit anim id est laborum.";

  //! models
  static List<OnbourdingPageModel> listOnbourdingPages = [
    OnbourdingPageModel(
      title: Utils.synonymsForQUIZ,
      description: Utils.synonymsForQUIZ,
      image: AssetsValuesManager.onbourding1,
      indicator: AssetsValuesManager.pageIndicator1,
    ),
    OnbourdingPageModel(
      title: Utils.antonymsOfQUIZ,
      description: Utils.antonymsOfQUIZDescription,
      image: AssetsValuesManager.onbourding2,
      indicator: AssetsValuesManager.pageIndicator2,
    ),
    OnbourdingPageModel(
      title: Utils.coolQuiz,
      description: Utils.coolQuizDescription,
      image: AssetsValuesManager.onbourding3,
      indicator: AssetsValuesManager.pageIndicator3,
    ),
  ];

  //* second model
  static List<QuestionModel> questionList = [
    QuestionModel(
        question: "Which widget adds internal spacing around its child widget",
        correctAnswer: "Padding",
        ListAnswers: [
          "Padding",
          "Container",
          "SizedBox",
          "Align"
        ]
    ),
    QuestionModel(
      question: "Which company developed Flutter",
      correctAnswer: "Google",
      ListAnswers: [
        "Microsoft",
        "Google",
        "Apple",
        "Facebook"
      ],
    ),
    QuestionModel(
      question: "Which programming language is used in Flutter",
      correctAnswer: "Dart",
      ListAnswers: [
        "Java",
        "Dart",
        "Kotlin",
        "Swift"
      ],
    ),
    QuestionModel(
      question: "Which widget is used to display simple text on the screen",
      correctAnswer: "Text",
      ListAnswers: [
        "Container",
        "Column",
        "Text",
        "Scaffold"
      ],
    ),
    QuestionModel(
      question: "Which widget arranges its children vertically",
      correctAnswer: "Column",
      ListAnswers: [
        "Row",
        "Column",
        "Stack",
        "ListView"
      ],
    ),
    QuestionModel(
      question: "Which widget provides the basic visual structure for a page in a Flutter app",
      correctAnswer: "Scaffold",
      ListAnswers: [
        "Container",
        "Scaffold",
        "Text",
        "Image"
      ],
    ),
    QuestionModel(
      question: "Which property is used to change the background color of a Container",
      correctAnswer: "color",
      ListAnswers: [
        "height",
        "margin",
        "color",
        "child"
      ],
    ),
    QuestionModel(
      question: "Which widget is used to arrange widgets next to each other horizontally",
      correctAnswer: "Row",
      ListAnswers: [
        "Column",
        "Row",
        "Stack",
        "ListView"
      ],
    ),
    QuestionModel(
      question: "Which widget adds internal spacing around its child widget",
      correctAnswer: "Padding",
      ListAnswers: [
        "Padding",
        "Container",
        "SizedBox",
        "Align"
      ],
    ),
    QuestionModel(
      question: "Which function is the entry point of a Flutter app",
      correctAnswer: "main()",
      ListAnswers: [
        "build()",
        "main()",
        "start()",
        "run()"
      ],
    ),
  ];
//list
}