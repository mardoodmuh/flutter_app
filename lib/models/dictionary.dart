import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yabanizy/config.dart';

class Category {
  final int id;
  final String slug;
  final String nameEn;
  final String nameAr;

  Category({
    required this.id,
    required this.slug,
    required this.nameEn,
    required this.nameAr,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      slug: json['slug'] ?? '',
      nameEn: json['name_en'] ?? '',
      nameAr: json['name_ar'] ?? '',
    );
  }
}

class DictionaryEntry {
  final int id;
  final String kanjiForm;
  final String reading;
  final String meaningEn;
  final String meaningAr;
  final List<Category> categories;

  DictionaryEntry({
    required this.id,
    required this.kanjiForm,
    required this.reading,
    required this.meaningEn,
    required this.meaningAr,
    required this.categories,
  });

  String get displayForm => kanjiForm.isNotEmpty ? kanjiForm : reading;
  String get displayMeaning => meaningAr.isNotEmpty ? meaningAr : meaningEn;

  factory DictionaryEntry.fromJson(Map<String, dynamic> json) {
    var categoryList = (json['categories'] as List?) ?? [];
    return DictionaryEntry(
      id: json['id'] ?? 0,
      kanjiForm: json['kanji_form'] ?? '',
      reading: json['reading'] ?? '',
      meaningEn: json['meaning_en'] ?? '',
      meaningAr: json['meaning_ar'] ?? '',
      categories: categoryList.map((c) => Category.fromJson(c)).toList(),
    );
  }
}

class DictionaryApiService {
  static Future<List<Category>> fetchCategories() async {
    final response =
        await http.get(Uri.parse('$apiBaseUrl/api/dictionary/categories/'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }
    final List<dynamic> jsonResponse =
        json.decode(utf8.decode(response.bodyBytes));
    return jsonResponse.map((data) => Category.fromJson(data)).toList();
  }

  static Future<List<DictionaryEntry>> search({
    String? query,
    String? majorSlug,
  }) async {
    final params = <String, String>{};
    if (query != null && query.isNotEmpty) params['q'] = query;
    if (majorSlug != null && majorSlug.isNotEmpty) params['major'] = majorSlug;
    final uri = Uri.parse('$apiBaseUrl/api/dictionary/entries/')
        .replace(queryParameters: params.isEmpty ? null : params);
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to search dictionary');
    }
    final List<dynamic> jsonResponse =
        json.decode(utf8.decode(response.bodyBytes));
    return jsonResponse.map((data) => DictionaryEntry.fromJson(data)).toList();
  }
}
