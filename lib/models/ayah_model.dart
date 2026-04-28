class Ayah {
  final int number; // global ayah number (1-6236)
  final int numberInSurah;
  final int numberInPage;
  final int surahNumber;
  final String text;
  final int page; // Madinah Mushaf page (1-604)
  final int juz; // 1-30
  final int hizb; // 1-60
  final int rubElHizb; // 1-240
  final bool sajda;
  final String? sajdaType; // "recommended" or "obligatory"

  const Ayah({
    required this.number,
    required this.numberInSurah,
    required this.numberInPage,
    required this.surahNumber,
    required this.text,
    required this.page,
    required this.juz,
    required this.hizb,
    required this.rubElHizb,
    this.sajda = false,
    this.sajdaType,
  });

  factory Ayah.fromJson(Map<String, dynamic> json, {int? surahNumber}) {
    return Ayah(
      number: json['number'] as int,
      numberInSurah: json['number_in_surah'] as int,
      numberInPage: json['number_in_page'] as int,
      surahNumber: surahNumber ?? json['surah_number'] as int,
      text: json['text'] as String,
      page: json['page'] as int,
      juz: json['juz'] as int,
      hizb: json['hizb'] as int,
      rubElHizb: json['rub_el_hizb'] as int,
      sajda: json['sajda'] as bool? ?? false,
      sajdaType: json['sajda_type'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'number': number,
    'number_in_surah': numberInSurah,
    'number_in_page': numberInPage,
    'surah_number': surahNumber,
    'text': text,
    'page': page,
    'juz': juz,
    'hizb': hizb,
    'rub_el_hizb': rubElHizb,
    'sajda': sajda,
    'sajda_type': sajdaType,
  };
}
