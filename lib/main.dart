import 'package:flutter/material.dart';
import 'services/quran_repository.dart';
import 'screens/surah_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await QuranRepository.instance.init();
  runApp(const QuranMushafApp());
}

class QuranMushafApp extends StatelessWidget {
  const QuranMushafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'القرآن الكريم',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        fontFamily: 'ScheherazadeNew',
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          brightness: Brightness.dark,
        ),
        fontFamily: 'ScheherazadeNew',
        useMaterial3: true,
      ),
      home: const SurahListScreen(),
    );
  }
}
