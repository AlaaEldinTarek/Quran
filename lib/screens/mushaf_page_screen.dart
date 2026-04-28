import 'package:flutter/material.dart';
import '../services/quran_repository.dart';
import '../models/ayah_model.dart';

class MushafPageScreen extends StatefulWidget {
  final int initialPage;

  const MushafPageScreen({super.key, this.initialPage = 1});

  @override
  State<MushafPageScreen> createState() => _MushafPageScreenState();
}

class _MushafPageScreenState extends State<MushafPageScreen> {
  late PageController _pageController;
  static const int _totalPages = 604;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialPage - 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _PageTitle(controller: _pageController),
        centerTitle: true,
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: _totalPages,
        onPageChanged: (_) => setState(() {}),
        itemBuilder: (context, index) {
          final pageNumber = index + 1;
          return _MushafPage(pageNumber: pageNumber);
        },
      ),
      bottomNavigationBar: _PageNavBar(controller: _pageController),
    );
  }
}

class _PageTitle extends StatelessWidget {
  final PageController controller;
  const _PageTitle({required this.controller});

  @override
  Widget build(BuildContext context) {
    final page = (controller.hasClients ? controller.page?.round() : 0) ?? 0;
    final pageNumber = page + 1;
    final juz = QuranRepository.instance.getJuzForPage(pageNumber);
    final hizb = QuranRepository.instance.getHizbForPage(pageNumber);

    return Text(
      'صفحة $pageNumber  •  الجزء $juz  •  الحزب $hizb',
      style: const TextStyle(fontSize: 14),
    );
  }
}

class _PageNavBar extends StatelessWidget {
  final PageController controller;
  const _PageNavBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    final currentPage = (controller.hasClients ? controller.page?.round() : 0) ?? 0;
    final pageNumber = currentPage + 1;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: pageNumber < 604
                  ? () => controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      )
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              '$pageNumber / 604',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: pageNumber > 1
                  ? () => controller.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      )
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _MushafPage extends StatelessWidget {
  final int pageNumber;
  const _MushafPage({required this.pageNumber});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Ayah>>(
      future: QuranRepository.instance.getPageAyahs(pageNumber),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return Center(child: Text('خطأ في تحميل الصفحة'));
        }

        final ayahs = snapshot.data!;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SurahHeaders(ayahs: ayahs),
                const SizedBox(height: 12),
                _PageContent(ayahs: ayahs),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SurahHeaders extends StatelessWidget {
  final List<Ayah> ayahs;
  const _SurahHeaders({required this.ayahs});

  @override
  Widget build(BuildContext context) {
    final surahNumbers = ayahs.map((a) => a.surahNumber).toSet();
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: surahNumbers.map((sn) {
        final surah = QuranRepository.instance.getSurah(sn);
        final isFirstAyah = ayahs.any((a) => a.surahNumber == sn && a.numberInSurah == 1);

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'سورة ${surah.nameArabic}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            if (isFirstAyah && surah.hasBismillah)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                  style: TextStyle(fontSize: 20, fontFamily: 'ScheherazadeNew'),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        );
      }).toList(),
    );
  }
}

class _PageContent extends StatelessWidget {
  final List<Ayah> ayahs;
  const _PageContent({required this.ayahs});

  @override
  Widget build(BuildContext context) {
    return Text(
      ayahs.map((a) => '${a.text} ﴿${_toArabicNumber(a.numberInSurah)}﴾').join(' '),
      style: const TextStyle(
        fontSize: 24,
        height: 2.2,
        fontFamily: 'ScheherazadeNew',
      ),
      textAlign: TextAlign.justify,
    );
  }

  String _toArabicNumber(int number) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((d) => arabicDigits[int.parse(d)]).join();
  }
}
