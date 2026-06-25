import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';
import 'package:provider/provider.dart';
import '../models/story.dart';
import '../services/score_service.dart';

class QuizWidget extends StatefulWidget {
  final StoryQuestion question;
  final VoidCallback? onNext;
  const QuizWidget({super.key, required this.question, this.onNext});

  @override
  State<QuizWidget> createState() => _QuizWidgetState();
}

class _QuizWidgetState extends State<QuizWidget> {
  int? _selected;
  bool _answered = false;
  late ConfettiController _confetti;

  static const _letters = ['A', 'B', 'C', 'D'];
  static const _colors = [
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFF6C63FF),
    Color(0xFFFF9F43),
  ];

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  void _pick(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
    });
    if (i == widget.question.correctIndex) {
      _confetti.play();
      context.read<ScoreService>().addCorrect();
    } else {
      context.read<ScoreService>().addIncorrect();
    }
  }

  Color _tileColor(int i) {
    if (!_answered) return _colors[i % _colors.length];
    if (i == widget.question.correctIndex) return const Color(0xFF2ED573);
    if (i == _selected) return const Color(0xFFFF4757);
    return const Color(0xFFCCCCCC);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Question card
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A0533), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7C3AED).withOpacity(0.35),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(widget.question.emoji,
                          style: const TextStyle(fontSize: 44))
                      .animate()
                      .scale(duration: 500.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 14),
                  Text(
                    widget.question.question,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Options
            ...List.generate(widget.question.options.length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GestureDetector(
                  onTap: () => _pick(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 15),
                    decoration: BoxDecoration(
                      color: _answered
                          ? _tileColor(i)
                          : _tileColor(i).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: _tileColor(i),
                        width: _selected == i ? 2.5 : 1.8,
                      ),
                      boxShadow: _selected == i
                          ? [
                              BoxShadow(
                                color: _tileColor(i).withOpacity(0.3),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: _answered
                                ? Colors.white.withOpacity(0.25)
                                : _tileColor(i),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              _letters[i],
                              style: GoogleFonts.fredoka(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.question.options[i],
                            style: GoogleFonts.nunito(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _answered
                                  ? Colors.white
                                  : const Color(0xFF2D2D2D),
                            ),
                          ),
                        ),
                        if (_answered && i == widget.question.correctIndex)
                          const Text('✅', style: TextStyle(fontSize: 20))
                        else if (_answered && i == _selected && i != widget.question.correctIndex)
                          const Text('❌', style: TextStyle(fontSize: 20)),
                      ],
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(delay: Duration(milliseconds: i * 90))
                    .slideX(
                        begin: 0.08,
                        delay: Duration(milliseconds: i * 90),
                        curve: Curves.easeOut),
              );
            }),

            // Feedback
            if (_answered) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _selected == widget.question.correctIndex
                      ? const Color(0xFFE8FFF2)
                      : const Color(0xFFFFF0F0),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _selected == widget.question.correctIndex
                        ? const Color(0xFF2ED573)
                        : const Color(0xFFFF4757),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      _selected == widget.question.correctIndex
                          ? '🎉 You got it right!'
                          : '😊 Good try! Here\'s the answer:',
                      style: GoogleFonts.fredoka(
                        fontSize: 18,
                        color: _selected == widget.question.correctIndex
                            ? const Color(0xFF1A7A3A)
                            : const Color(0xFFCC2200),
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.question.explanation,
                      style: GoogleFonts.nunito(
                        fontSize: 13.5,
                        color: const Color(0xFF4A4A6A),
                        fontWeight: FontWeight.w600,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (widget.onNext != null) ...[
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: widget.onNext,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7C3AED), Color(0xFFBB86FC)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF7C3AED).withOpacity(0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Text(
                            'Next  →',
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.15),
            ],
          ],
        ),

        // Confetti
        ConfettiWidget(
          confettiController: _confetti,
          blastDirectionality: BlastDirectionality.explosive,
          numberOfParticles: 36,
          maxBlastForce: 35,
          minBlastForce: 12,
          emissionFrequency: 0.05,
          colors: const [
            Color(0xFFFFD93D), Color(0xFFFF6B9D),
            Color(0xFF7C3AED), Color(0xFF4ECDC4),
            Color(0xFFFF6B6B), Color(0xFFBB86FC),
          ],
        ),
      ],
    );
  }
}
