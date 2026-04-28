class Surah {
  final int number;
  final String name;
  final String nameArabic;
  final String nameEnglish;
  final int ayahsCount;
  final String revelationType; // "Meccan" or "Medinan"
  final int revelationOrder;
  final int pageStart;
  final int pageEnd;
  final List<int> juzList;

  const Surah({
    required this.number,
    required this.name,
    required this.nameArabic,
    required this.nameEnglish,
    required this.ayahsCount,
    required this.revelationType,
    required this.revelationOrder,
    required this.pageStart,
    required this.pageEnd,
    required this.juzList,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'] as int,
      name: json['name'] as String,
      nameArabic: json['name_arabic'] as String,
      nameEnglish: json['name_english'] as String,
      ayahsCount: json['ayahs_count'] as int,
      revelationType: json['revelation_type'] as String,
      revelationOrder: json['revelation_order'] as int,
      pageStart: json['page_start'] as int,
      pageEnd: json['page_end'] as int,
      juzList: (json['juz_list'] as List).cast<int>(),
    );
  }

  bool get isMeccan => revelationType == "Meccan";
  bool get isMedinan => revelationType == "Medinan";
  bool get hasBismillah => number != 1 && number != 9;
}
