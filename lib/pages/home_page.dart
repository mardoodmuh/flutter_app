import 'package:flutter/material.dart';
import 'package:yabanizy/l10n/app_localizations.dart';
import 'package:yabanizy/pages/dictionary_page.dart';
import 'package:yabanizy/pages/hiragana_page.dart';
import 'package:yabanizy/pages/kanji_page.dart';
import 'package:yabanizy/pages/katakana_page.dart';
import 'package:yabanizy/pages/quiz_page.dart';

const _tealColor = Color.fromARGB(255, 0, 148, 148);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.appTitle,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        backgroundColor: _tealColor,
      ),
      body: Container(
        color: _tealColor,
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _HomeButton(
                label: l10n.navHiragana,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HiraganaPage(title: 'hiragana')),
                ),
              ),
              _HomeButton(
                label: l10n.navKatakana,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KatakanaPage(title: 'katakana')),
                ),
              ),
              _HomeButton(
                label: l10n.navKanji,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KanjiPage()),
                ),
              ),
              _HomeButton(
                label: l10n.navDictionary,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DictionaryPage()),
                ),
              ),
              _HomeButton(
                label: l10n.navQuizzes,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizTrackPage()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeButton extends StatelessWidget {
  const _HomeButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SizedBox(
        width: 220,
        child: ElevatedButton(onPressed: onPressed, child: Text(label)),
      ),
    );
  }
}
