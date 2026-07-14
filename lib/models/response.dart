import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yabanizy/config.dart';

class Ex {
  int id;
  String word;
  String meaningCapitalized;
  String meaningAr;
  String romaji;

  Ex({
    required this.id,
    required this.word,
    required this.meaningCapitalized,
    required this.meaningAr,
    required this.romaji,
  });

  factory Ex.fromJson(Map<String, dynamic> json) {
    return Ex(
      id: json['id'] ?? 0,
      word: json['word'] ?? '',
      meaningCapitalized: json['meaning_capitalized'] ?? '',
      meaningAr: json['meaning_ar'] ?? '',
      romaji: json['romaji'] ?? '',
    );
  }

  /// Arabic meaning when available, falling back to the English one so the
  /// screen never shows a blank label while translation coverage grows.
  String get displayMeaning => meaningAr.isNotEmpty ? meaningAr : meaningCapitalized;
}

class Hiragana {
  int id;
  List<Ex> ex;
  String sound;
  String vowel;
  String hiragana;
  String kanaType;

  Hiragana({
    required this.id,
    required this.ex,
    required this.sound,
    required this.vowel,
    required this.hiragana,
    required this.kanaType,
  });

  factory Hiragana.fromJson(Map<String, dynamic> json) {
    var exList = json['ex'] as List;
    List<Ex> exData = exList.map((e) => Ex.fromJson(e)).toList();

    return Hiragana(
      id: json['id'] ?? 0,
      ex: exData,
      sound: json['sound'] ?? '',
      vowel: json['vowel'] ?? '',
      hiragana: json['hiragana'] ?? '',
      kanaType: json['kanaType'] ?? '',
    );
  }
}

class Katakana {
  int id;
  List<Ex> ex;
  String sound;
  String vowel;
  String katakana;
  String kanaType;

  Katakana({
    required this.id,
    required this.ex,
    required this.sound,
    required this.vowel,
    required this.katakana,
    required this.kanaType,
  });

  factory Katakana.fromJson(Map<String, dynamic> json) {
    var exList = json['ex'] as List;
    List<Ex> exData = exList.map((e) => Ex.fromJson(e)).toList();

    return Katakana(
      id: json['id'] ?? 0,
      ex: exData,
      sound: json['sound'] ?? '',
      vowel: json['vowel'] ?? '',
      katakana: json['katakana'] ?? '',
      kanaType: json['kanaType'] ?? '',
    );
  }
}

class KanaTypes {
  int id;
  String kanaType;
  List<Hiragana> hiragana;
  List<Katakana> katakana;

  KanaTypes({
    required this.id,
    required this.kanaType,
    required this.hiragana,
    required this.katakana,
  });

  factory KanaTypes.fromJson(Map<String, dynamic> json) {
    var hiraganaList = json['hiragana'] as List;
    var katakanaList = json['katakana'] as List;
    List<Hiragana> hiraganaData =
        hiraganaList.map((e) => Hiragana.fromJson(e)).toList();
    List<Katakana> katakanaData =
        katakanaList.map((e) => Katakana.fromJson(e)).toList();

    return KanaTypes(
      id: json['id'] ?? 0,
      kanaType: json['kanaType'] ?? '',
      hiragana: hiraganaData,
      katakana: katakanaData,
    );
  }
}

class ApiService {
  static Future<List<KanaTypes>> fetchData() async {
    final response =
        await http.get(Uri.parse('$apiBaseUrl/api/kanatypes/'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse =
          json.decode(utf8.decode(response.bodyBytes));
      List<KanaTypes> kanaTypesList =
          jsonResponse.map((data) => KanaTypes.fromJson(data)).toList();
      return kanaTypesList;
    } else {
      throw Exception('Failed to load data');
    }
  }
}
