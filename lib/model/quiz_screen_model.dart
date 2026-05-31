class QuestionModel {
  String? _question;
  List<String>? _ListAnswers;
  dynamic _correctAnswer;

  QuestionModel({
    required String question,
    required List<String> ListAnswers,
    required dynamic correctAnswer,
  }){
    _question = question;
    _ListAnswers = ListAnswers;
    _correctAnswer = correctAnswer;
  }

  dynamic get correctAnswer => _correctAnswer;

  set correctAnswer(dynamic value) {
    _correctAnswer = value;
  }

  List<String> get ListAnswers => _ListAnswers!;

  set ListAnswers(List<String> value) {
    _ListAnswers = value;
  }

  String get question => _question!;

  set question(String value) {
    _question = value;
  }
}