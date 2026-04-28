import 'package:flutter/material.dart';
import '../models/ayah_model.dart';

class AyahWidget extends StatelessWidget {
  final Ayah ayah;
  final VoidCallback? onTap;
  final VoidCallback? onBookmark;
  final bool isBookmarked;

  const AyahWidget({
    super.key,
    required this.ayah,
    this.onTap,
    this.onBookmark,
    this.isBookmarked = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AyahNumberBadge(numberInSurah: ayah.numberInSurah),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      ayah.text,
                      style: const TextStyle(
                        fontSize: 24,
                        height: 2.0,
                        fontFamily: 'ScheherazadeNew',
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    if (ayah.sajda) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          ayah.sajdaType == 'obligatory'
                              ? '۩ سجدة واجبة'
                              : '۩ سجدة مستحبة',
                          style: TextStyle(
                            fontSize: 12,
                            color: ayah.sajdaType == 'obligatory'
                                ? Colors.red
                                : Colors.orange,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onBookmark != null)
                IconButton(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 20,
                    color: isBookmarked
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  onPressed: onBookmark,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AyahNumberBadge extends StatelessWidget {
  final int numberInSurah;

  const _AyahNumberBadge({required this.numberInSurah});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          _toArabicNumber(numberInSurah),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }

  String _toArabicNumber(int number) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((d) => arabicDigits[int.parse(d)]).join();
  }
}
