import 'package:flutter/material.dart';
import 'package:yabanizy/l10n/app_localizations.dart';
import 'package:yabanizy/models/kanji.dart';
import 'package:yabanizy/models/quiz.dart';
import 'package:yabanizy/models/response.dart';

enum QuizTrack { hiragana, katakana, kanji }

const _tealColor = Color.fromARGB(255, 0, 148, 148);

class QuizTrackPage extends StatelessWidget {
  const QuizTrackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navQuizzes)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.chooseTrack, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 24),
              _TrackButton(track: QuizTrack.hiragana, label: l10n.navHiragana),
              const SizedBox(height: 12),
              _TrackButton(track: QuizTrack.katakana, label: l10n.navKatakana),
              const SizedBox(height: 12),
              _TrackButton(track: QuizTrack.kanji, label: l10n.navKanji),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrackButton extends StatelessWidget {
  const _TrackButton({required this.track, required this.label});
  final QuizTrack track;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => QuizPlayPage(track: track)),
        ),
        child: Text(label),
      ),
    );
  }
}

class QuizPlayPage extends StatefulWidget {
  const QuizPlayPage({super.key, required this.track});
  final QuizTrack track;

  @override
  State<QuizPlayPage> createState() => _QuizPlayPageState();
}

class _QuizPlayPageState extends State<QuizPlayPage> {
  late Future<List<QuizQuestion>> _questionsFuture;
  int _index = 0;
  int _score = 0;
  String? _selectedOption;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _questionsFuture = _loadQuestions();
  }

  Future<List<QuizQuestion>> _loadQuestions() async {
    switch (widget.track) {
      case QuizTrack.hiragana:
      case QuizTrack.katakana:
        final kanaTypes = await ApiService.fetchData();
        final pairs = <MapEntry<String, String>>[];
        for (final group in kanaTypes) {
          final items = widget.track == QuizTrack.hiragana
              ? group.hiragana.expand((h) => h.ex)
              : group.katakana.expand((k) => k.ex);
          pairs.addAll(items.map((ex) => MapEntry(ex.word, ex.displayMeaning)));
        }
        return buildQuiz(pairs);
      case QuizTrack.kanji:
        final kanji = await KanjiApiService.fetchKanji();
        final pairs = kanji
            .map((k) => MapEntry(k.character, k.displayMeaning))
            .toList();
        return buildQuiz(pairs);
    }
  }

  void _selectOption(String option, String correctAnswer) {
    if (_answered) return;
    setState(() {
      _selectedOption = option;
      _answered = true;
      if (option == correctAnswer) _score++;
    });
  }

  void _nextQuestion(int total) {
    setState(() {
      _index++;
      _selectedOption = null;
      _answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navQuizzes), backgroundColor: _tealColor),
      body: FutureBuilder<List<QuizQuestion>>(
        future: _questionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(l10n.errorLoading(snapshot.error.toString())));
          }
          final questions = snapshot.data ?? [];
          if (questions.isEmpty) {
            return Center(child: Text(l10n.noResults));
          }
          if (_index >= questions.length) {
            return _QuizResult(score: _score, total: questions.length, l10n: l10n);
          }
          final question = questions[_index];
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.quizScoreLabel(_score, questions.length),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.quizPickMeaning(question.prompt),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                ...question.options.map((option) {
                  final isCorrect = option == question.correctAnswer;
                  final isSelected = option == _selectedOption;
                  Color? color;
                  if (_answered && isCorrect) {
                    color = Colors.green;
                  } else if (_answered && isSelected) {
                    color = Colors.red;
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: ElevatedButton(
                      style: color != null
                          ? ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white)
                          : null,
                      onPressed: () => _selectOption(option, question.correctAnswer),
                      child: Text(option),
                    ),
                  );
                }),
                const Spacer(),
                if (_answered)
                  ElevatedButton(
                    onPressed: () => _nextQuestion(questions.length),
                    child: Text(
                      _index + 1 >= questions.length ? l10n.quizFinish : l10n.quizNext,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _QuizResult extends StatelessWidget {
  const _QuizResult({required this.score, required this.total, required this.l10n});
  final int score;
  final int total;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(l10n.quizFinished, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(l10n.quizScoreLabel(score, total), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
