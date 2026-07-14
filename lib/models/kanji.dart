import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yabanizy/config.dart';

class KanjiEntry {
  final int id;
  final String character;
  final int? strokeCount;
  final String? jlptLevel;
  final String meaningEn;
  final String meaningAr;
  final int? sequenceOrder;

  KanjiEntry({
    required this.id,
    required this.character,
    required this.strokeCount,
    required this.jlptLevel,
    required this.meaningEn,
    required this.meaningAr,
    required this.sequenceOrder,
  });

  String get displayMeaning => meaningAr.isNotEmpty ? meaningAr : meaningEn;

  factory KanjiEntry.fromJson(Map<String, dynamic> json) {
    return KanjiEntry(
      id: json['id'] ?? 0,
      character: json['character'] ?? '',
      strokeCount: json['stroke_count'],
      jlptLevel: json['jlpt_level'],
      meaningEn: json['meaning_en'] ?? '',
      meaningAr: json['meaning_ar'] ?? '',
      sequenceOrder: json['sequence_order'],
    );
  }
}

class KanjiApiService {
  static Future<List<KanjiEntry>> fetchKanji({String? jlptLevel}) async {
    final uri = Uri.parse('$apiBaseUrl/api/kanji/').replace(
      queryParameters: jlptLevel != null ? {'jlpt': jlptLevel} : null,
    );
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load kanji');
    }
    final List<dynamic> jsonResponse =
        json.decode(utf8.decode(response.bodyBytes));
    return jsonResponse.map((data) => KanjiEntry.fromJson(data)).toList();
  }
}
