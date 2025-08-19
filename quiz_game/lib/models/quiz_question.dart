class QuizQuestion {
  final String question;
  final List<String> options;

  const QuizQuestion(this.question, this.options);

  List<String> getShuffledOptions() {
    final shuffled = List.of(options);
    shuffled.shuffle();
    return shuffled;
  }
}