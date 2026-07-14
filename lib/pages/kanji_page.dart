import 'package:flutter/material.dart';
import 'package:yabanizy/l10n/app_localizations.dart';
import 'package:yabanizy/models/kanji.dart';

const _tealColor = Color.fromARGB(255, 0, 148, 148);

class KanjiPage extends StatefulWidget {
  const KanjiPage({super.key});

  @override
  State<KanjiPage> createState() => _KanjiPageState();
}

class _KanjiPageState extends State<KanjiPage> {
  String? _jlptFilter;
  late Future<List<KanjiEntry>> _future;

  static const _levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

  @override
  void initState() {
    super.initState();
    _future = KanjiApiService.fetchKanji();
  }

  void _applyFilter(String? level) {
    setState(() {
      _jlptFilter = level;
      _future = KanjiApiService.fetchKanji(jlptLevel: level);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.kanjiListTitle),
        backgroundColor: _tealColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l10n.allMajors),
                  selected: _jlptFilter == null,
                  onSelected: (_) => _applyFilter(null),
                ),
                ..._levels.map(
                  (level) => ChoiceChip(
                    label: Text(level),
                    selected: _jlptFilter == level,
                    onSelected: (_) => _applyFilter(level),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<KanjiEntry>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text(l10n.errorLoading(snapshot.error.toString())));
                }
                final items = snapshot.data ?? [];
                if (items.isEmpty) {
                  return Center(child: Text(l10n.noResults));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final kanji = items[index];
                    return ListTile(
                      leading: Text(
                        kanji.character,
                        style: const TextStyle(fontSize: 28),
                      ),
                      title: Text(kanji.displayMeaning),
                      trailing: kanji.jlptLevel != null
                          ? Text(l10n.jlptLevel(kanji.jlptLevel!))
                          : null,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
