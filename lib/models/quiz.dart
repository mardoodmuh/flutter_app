import 'dart:math';

class QuizQuestion {
  final String prompt;
  final String correctAnswer;
  final List<String> options;

  QuizQuestion({
    required this.prompt,
    required this.correctAnswer,
    required this.options,
  });
}

/// Builds simple multiple-choice questions from (prompt -> correct answer)
/// pairs, e.g. (japanese word -> Arabic meaning) or (kanji -> meaning).
/// Fully client-side so it works with the data the app already fetches,
/// with no dependency on the backend quiz-attempt endpoints (those require
/// a signed-in user; this is the anonymous, always-available quiz mode).
List<QuizQuestion> buildQuiz(
  List<MapEntry<String, String>> pairs, {
  int questionCount = 10,
  int optionCount = 4,
}) {
  final rnd = Random();
  final uniquePairs = <String, String>{};
  for (final pair in pairs) {
    if (pair.key.isNotEmpty && pair.value.isNotEmpty) {
      uniquePairs[pair.key] = pair.value;
    }
  }
  final entries = uniquePairs.entries.toList()..shuffle(rnd);
  final selected = entries.take(min(questionCount, entries.length)).toList();
  final allAnswers = uniquePairs.values.toSet().toList();

  return selected.map((item) {
    final distractors = List<String>.from(allAnswers)
      ..remove(item.value)
      ..shuffle(rnd);
    final options = [item.value, ...distractors.take(optionCount - 1)]
      ..shuffle(rnd);
    return QuizQuestion(
      prompt: item.key,
      correctAnswer: item.value,
      options: options,
    );
  }).toList();
}
