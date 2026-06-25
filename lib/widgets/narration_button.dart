import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/tts_service.dart';

class NarrationButton extends StatelessWidget {
  final String storyText;
  const NarrationButton({super.key, required this.storyText});

  @override
  Widget build(BuildContext context) {
    return Consumer<TtsService>(
      builder: (context, tts, _) {
        final isPlaying = tts.isPlaying;
        return GestureDetector(
          onTap: () => tts.speak(storyText),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isPlaying
                    ? [const Color(0xFFFF6B9D), const Color(0xFFFF8E53)]
                    : [const Color(0xFF7C3AED), const Color(0xFFBB86FC)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: (isPlaying
                          ? const Color(0xFFFF6B9D)
                          : const Color(0xFF7C3AED))
                      .withOpacity(0.38),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isPlaying) ...[
                  _WaveBar(delay: 0),
                  const SizedBox(width: 3),
                  _WaveBar(delay: 120),
                  const SizedBox(width: 3),
                  _WaveBar(delay: 240),
                  const SizedBox(width: 3),
                  _WaveBar(delay: 360),
                  const SizedBox(width: 12),
                ] else ...[
                  const Text('🔊', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                ],
                Text(
                  isPlaying ? 'Tap to Stop' : 'Listen to Story',
                  style: GoogleFonts.fredoka(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _WaveBar extends StatelessWidget {
  final int delay;
  const _WaveBar({required this.delay});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 18,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
    )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scaleY(
          begin: 0.25,
          end: 1.0,
          duration: Duration(milliseconds: 400 + delay),
          curve: Curves.easeInOut,
        );
  }
}
