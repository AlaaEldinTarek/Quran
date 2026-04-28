class Juz {
  final int number;
  final String nameArabic;
  final String nameEnglish;
  final int pageStart;
  final int pageEnd;
  final List<JuzSurah> surahs;

  const Juz({
    required this.number,
    required this.nameArabic,
    required this.nameEnglish,
    required this.pageStart,
    required this.pageEnd,
    required this.surahs,
  });

  factory Juz.fromJson(Map<String, dynamic> json) {
    return Juz(
      number: json['number'] as int,
      nameArabic: json['name_arabic'] as String,
      nameEnglish: json['name_english'] as String,
      pageStart: json['page_start'] as int,
      pageEnd: json['page_end'] as int,
      surahs: (json['surahs'] as List)
          .map((s) => JuzSurah.fromJson(s as Map<String, dynamic>))
          .toList(),
    );
  }
}

class JuzSurah {
  final int surahNumber;
  final int ayahStart;
  final int ayahEnd;

  const JuzSurah({
    required this.surahNumber,
    required this.ayahStart,
    required this.ayahEnd,
  });

  factory JuzSurah.fromJson(Map<String, dynamic> json) {
    return JuzSurah(
      surahNumber: json['surah_number'] as int,
      ayahStart: json['ayah_start'] as int,
      ayahEnd: json['ayah_end'] as int,
    );
  }
}

class Hizb {
  final int number;
  final int juzNumber;
  final int pageStart;
  final int pageEnd;

  const Hizb({
    required this.number,
    required this.juzNumber,
    required this.pageStart,
    required this.pageEnd,
  });

  factory Hizb.fromJson(Map<String, dynamic> json) {
    return Hizb(
      number: json['number'] as int,
      juzNumber: json['juz_number'] as int,
      pageStart: json['page_start'] as int,
      pageEnd: json['page_end'] as int,
    );
  }
}

class MushafPage {
  final int pageNumber;
  final List<PageAyah> ayahs;
  final List<int> surahNumbers;

  const MushafPage({
    required this.pageNumber,
    required this.ayahs,
    required this.surahNumbers,
  });

  factory MushafPage.fromJson(Map<String, dynamic> json) {
    return MushafPage(
      pageNumber: json['page'] as int,
      ayahs: (json['ayahs'] as List)
          .map((a) => PageAyah.fromJson(a as Map<String, dynamic>))
          .toList(),
      surahNumbers: (json['surah_numbers'] as List).cast<int>(),
    );
  }
}

class PageAyah {
  final int surahNumber;
  final int ayahNumber;
  final String text;
  final int numberInSurah;

  const PageAyah({
    required this.surahNumber,
    required this.ayahNumber,
    required this.text,
    required this.numberInSurah,
  });

  factory PageAyah.fromJson(Map<String, dynamic> json) {
    return PageAyah(
      surahNumber: json['surah'] as int,
      ayahNumber: json['ayah'] as int,
      text: json['text'] as String,
      numberInSurah: json['number_in_surah'] as int,
    );
  }
}
