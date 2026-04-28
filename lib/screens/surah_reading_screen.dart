import 'package:flutter/material.dart';
import '../services/quran_repository.dart';
import '../models/surah_model.dart';
import '../models/ayah_model.dart';
import '../widgets/bismillah_header.dart';

class SurahReadingScreen extends StatefulWidget {
  final int surahNumber;

  const SurahReadingScreen({super.key, required this.surahNumber});

  @override
  State<SurahReadingScreen> createState() => _SurahReadingScreenState();
}

class _SurahReadingScreenState extends State<SurahReadingScreen> {
  List<Ayah>? _ayahs;
  late Surah _surah;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSurah();
  }

  Future<void> _loadSurah() async {
    _surah = QuranRepository.instance.getSurah(widget.surahNumber);
    final ayahs = await QuranRepository.instance.getSurahAyahs(widget.surahNumber);
    if (mounted) {
      setState(() {
        _ayahs = ayahs;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _surah.nameArabic,
          style: const TextStyle(fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          if (widget.surahNumber > 1)
            IconButton(
              icon: const Icon(Icons.navigate_before),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SurahReadingScreen(surahNumber: widget.surahNumber - 1),
                  ),
                );
              },
              tooltip: 'السورة السابقة',
            ),
          if (widget.surahNumber < 114)
            IconButton(
              icon: const Icon(Icons.navigate_next),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SurahReadingScreen(surahNumber: widget.surahNumber + 1),
                  ),
                );
              },
              tooltip: 'السورة التالية',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildAyahs(),
    );
  }

  Widget _buildAyahs() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_surah.hasBismillah) const BismillahHeader(),
            const SizedBox(height: 16),
            Text(
              _ayahs!.map((a) => '${a.text} ﴿${_toArabicNumber(a.numberInSurah)}﴾').join(' '),
              style: const TextStyle(
                fontSize: 24,
                height: 2.2,
                fontFamily: 'ScheherazadeNew',
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 32),
            _SurahInfoFooter(surah: _surah),
          ],
        ),
      ),
    );
  }

  String _toArabicNumber(int number) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((d) => arabicDigits[int.parse(d)]).join();
  }
}

class _SurahInfoFooter extends StatelessWidget {
  final Surah surah;
  const _SurahInfoFooter({required this.surah});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _InfoChip(label: 'الآيات', value: '${surah.ayahsCount}'),
              _InfoChip(label: 'النوع', value: surah.isMeccan ? 'مكية' : 'مدنية'),
              _InfoChip(label: 'الصفحات', value: '${surah.pageStart}-${surah.pageEnd}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final String value;
  const _InfoChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
