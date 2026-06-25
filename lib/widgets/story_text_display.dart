import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/tts_service.dart';

class StoryTextDisplay extends StatelessWidget {
  final String storyText;
  const StoryTextDisplay({super.key, required this.storyText});

  @override
  Widget build(BuildContext context) {
    return Consumer<TtsService>(
      builder: (context, tts, _) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withValues(alpha: 0.07),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: tts.currentWord.isNotEmpty
              ? _buildHighlighted(storyText, tts.currentWord)
              : _plainText(storyText),
        );
      },
    );
  }

  Widget _plainText(String text) => Text(
        text,
        style: GoogleFonts.nunito(
          fontSize: 15.5,
          height: 1.85,
          color: const Color(0xFF2D2D2D),
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildHighlighted(String text, String word) {
    final clean = word.toLowerCase().replaceAll(RegExp(r'[^\w]'), '');
    if (clean.isEmpty) return _plainText(text);
    final spans = <TextSpan>[];
    final lower = text.toLowerCase();
    int start = 0;
    while (start < text.length) {
      final idx = lower.indexOf(clean, start);
      if (idx == -1) {
        spans.add(_span(text.substring(start)));
        break;
      }
      if (idx > start) spans.add(_span(text.substring(start, idx)));
      spans.add(TextSpan(
        text: text.substring(idx, idx + clean.length),
        style: GoogleFonts.nunito(
          fontSize: 15.5,
          height: 1.85,
          fontWeight: FontWeight.w900,
          color: const Color(0xFF7C3AED),
          backgroundColor: const Color(0xFFFFD93D).withOpacity(0.4),
        ),
      ));
      start = idx + clean.length;
    }
    return RichText(text: TextSpan(children: spans));
  }

  TextSpan _span(String t) => TextSpan(
        text: t,
        style: GoogleFonts.nunito(
          fontSize: 15.5,
          height: 1.85,
          color: const Color(0xFF2D2D2D),
          fontWeight: FontWeight.w500,
        ),
      );
}
