import 'dart:async';

import 'package:flutter/material.dart';
import 'package:yabanizy/l10n/app_localizations.dart';
import 'package:yabanizy/models/dictionary.dart';

const _tealColor = Color.fromARGB(255, 0, 148, 148);

class DictionaryPage extends StatefulWidget {
  const DictionaryPage({super.key});

  @override
  State<DictionaryPage> createState() => _DictionaryPageState();
}

class _DictionaryPageState extends State<DictionaryPage> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String? _selectedMajor;
  List<Category> _categories = [];
  late Future<List<DictionaryEntry>> _future;

  @override
  void initState() {
    super.initState();
    _future = DictionaryApiService.search();
    DictionaryApiService.fetchCategories().then((categories) {
      if (mounted) setState(() => _categories = categories);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _runSearch() {
    setState(() {
      _future = DictionaryApiService.search(
        query: _controller.text,
        majorSlug: _selectedMajor,
      );
    });
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _runSearch);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navDictionary), backgroundColor: _tealColor),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              onChanged: _onQueryChanged,
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Align(
              alignment: Alignment.centerRight,
              child: DropdownButton<String?>(
                value: _selectedMajor,
                hint: Text(l10n.filterByMajor),
                items: [
                  DropdownMenuItem(value: null, child: Text(l10n.allMajors)),
                  ..._categories.map(
                    (c) => DropdownMenuItem(value: c.slug, child: Text(c.nameAr)),
                  ),
                ],
                onChanged: (value) {
                  setState(() => _selectedMajor = value);
                  _runSearch();
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: FutureBuilder<List<DictionaryEntry>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text(l10n.errorLoading(snapshot.error.toString())));
                }
                final entries = snapshot.data ?? [];
                if (entries.isEmpty) {
                  return Center(child: Text(l10n.noResults));
                }
                return ListView.builder(
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return ListTile(
                      title: Text('${entry.displayForm} (${entry.reading})'),
                      subtitle: Text(entry.displayMeaning),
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
