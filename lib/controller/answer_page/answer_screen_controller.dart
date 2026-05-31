class AnswerPageController{
  late Map studentAnswer;
  void getStudentAnswer(Map studentAnswer){
    this.studentAnswer = studentAnswer;
  }
  void printList(){
    print(studentAnswer);
  }

}