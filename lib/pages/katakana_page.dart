import 'package:flutter/material.dart';
import 'package:yabanizy/l10n/app_localizations.dart';
import 'package:yabanizy/models/response.dart';
import 'package:yabanizy/widgets/card_widget.dart';

class KatakanaPage extends StatelessWidget {
  const KatakanaPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.navKatakana,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        backgroundColor: const Color.fromARGB(255, 0, 148, 148),
      ),
      body: Container(
        color: const Color.fromARGB(255, 0, 148, 148),
        child: FutureBuilder(
          future: ApiService.fetchData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  l10n.errorLoading(snapshot.error.toString()),
                  style: const TextStyle(color: Colors.white),
                ),
              );
            } else {
              List<KanaTypes>? data = snapshot.data;
              return ListView.builder(
                itemCount: data!.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Column(
                      children: [
                        Text(
                          data[index].kanaType,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                        ...data[index].katakana.map(
                          (e) {
                            return CardWidget(
                              character: e.katakana,
                              vowel: e.vowel,
                              examples: [
                                ...e.ex.map((i) {
                                  return Text(
                                    '${i.word} ${i.displayMeaning}',
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.white),
                                  );
                                }).toList(),
                              ],
                              characters: title,
                              kanaType: data[index].kanaType,
                            );
                          },
                        )
                      ],
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
