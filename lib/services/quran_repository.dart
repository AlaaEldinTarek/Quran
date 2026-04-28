import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/surah_model.dart';
import '../models/ayah_model.dart';
import '../models/juz_model.dart';

class QuranRepository {
  static QuranRepository? _instance;
  static QuranRepository get instance => _instance ??= QuranRepository._();

  QuranRepository._();

  Map<String, dynamic>? _metadata;
  final Map<int, List<Ayah>> _surahCache = {};

  Future<void> init() async {
    final metaStr = await rootBundle.loadString('assets/quran/metadata.json');
    _metadata = json.decode(metaStr) as Map<String, dynamic>;
  }

  // ── Surahs ──

  List<Surah> getAllSurahs() {
    final list = _metadata!['surahs'] as List;
    return list.map((s) => Surah.fromJson(s as Map<String, dynamic>)).toList();
  }

  Surah getSurah(int surahNumber) {
    final list = _metadata!['surahs'] as List;
    final json = list.firstWhere(
      (s) => (s as Map<String, dynamic>)['number'] == surahNumber,
    ) as Map<String, dynamic>;
    return Surah.fromJson(json);
  }

  // ── Ayahs ──

  Future<List<Ayah>> getSurahAyahs(int surahNumber) async {
    if (_surahCache.containsKey(surahNumber)) {
      return _surahCache[surahNumber]!;
    }

    final padded = surahNumber.toString().padLeft(3, '0');
    final str = await rootBundle.loadString('assets/quran/surahs/$padded.json');
    final data = json.decode(str) as Map<String, dynamic>;
    final ayahsJson = data['ayahs'] as List;

    final ayahs = ayahsJson
        .map((a) => Ayah.fromJson(a as Map<String, dynamic>, surahNumber: surahNumber))
        .toList();

    _surahCache[surahNumber] = ayahs;
    return ayahs;
  }

  Future<Ayah> getAyah(int surahNumber, int ayahNumberInSurah) async {
    final ayahs = await getSurahAyahs(surahNumber);
    return ayahs.firstWhere((a) => a.numberInSurah == ayahNumberInSurah);
  }

  // ── Pages (Madinah Mushaf: 604 pages) ──

  Future<List<Ayah>> getPageAyahs(int pageNumber) async {
    final surahs = getAllSurahs();
    final List<Surah> candidates = surahs.where((s) =>
      pageNumber >= s.pageStart && pageNumber <= s.pageEnd
    ).toList();

    final List<Ayah> result = [];
    for (final surah in candidates) {
      final ayahs = await getSurahAyahs(surah.number);
      final matching = ayahs.where((a) => a.page == pageNumber);
      result.addAll(matching);
    }

    result.sort((a, b) => a.number.compareTo(b.number));
    return result;
  }

  // ── Juz ──

  List<Juz> getAllJuz() {
    final list = _metadata!['juz'] as List;
    return list.map((j) => Juz.fromJson(j as Map<String, dynamic>)).toList();
  }

  Juz getJuz(int juzNumber) {
    final list = _metadata!['juz'] as List;
    final json = list.firstWhere(
      (j) => (j as Map<String, dynamic>)['number'] == juzNumber,
    ) as Map<String, dynamic>;
    return Juz.fromJson(json);
  }

  Future<List<Ayah>> getJuzAyahs(int juzNumber) async {
    final juz = getJuz(juzNumber);
    final List<Ayah> result = [];
    for (final js in juz.surahs) {
      final ayahs = await getSurahAyahs(js.surahNumber);
      final subset = ayahs.where((a) =>
        a.numberInSurah >= js.ayahStart && a.numberInSurah <= js.ayahEnd
      );
      result.addAll(subset);
    }
    return result;
  }

  // ── Hizb ──

  List<Hizb> getAllHizb() {
    final list = _metadata!['hizb'] as List;
    return list.map((h) => Hizb.fromJson(h as Map<String, dynamic>)).toList();
  }

  // ── Sajda ──

  List<Map<String, dynamic>> getSajdaAyahs() {
    return (_metadata!['sajda'] as List)
        .map((s) => s as Map<String, dynamic>)
        .toList();
  }

  // ── Search ──

  Future<List<Ayah>> search(String query) async {
    final List<Ayah> results = [];
    for (int i = 1; i <= 114; i++) {
      final ayahs = await getSurahAyahs(i);
      for (final ayah in ayahs) {
        if (ayah.text.contains(query)) {
          results.add(ayah);
        }
      }
    }
    return results;
  }

  // ── Bookmark helpers ──

  int getJuzForPage(int page) {
    final juzList = _metadata!['juz'] as List;
    for (final j in juzList) {
      final jMap = j as Map<String, dynamic>;
      if (page >= (jMap['page_start'] as int) && page <= (jMap['page_end'] as int)) {
        return jMap['number'] as int;
      }
    }
    return 30;
  }

  int getHizbForPage(int page) {
    final hizbList = _metadata!['hizb'] as List;
    for (final h in hizbList) {
      final hMap = h as Map<String, dynamic>;
      if (page >= (hMap['page_start'] as int) && page <= (hMap['page_end'] as int)) {
        return hMap['number'] as int;
      }
    }
    return 60;
  }

  void clearCache() {
    _surahCache.clear();
  }
}
