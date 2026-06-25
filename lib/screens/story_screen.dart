import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/story.dart';
import '../services/tts_service.dart';
import '../widgets/narration_button.dart';
import '../widgets/quiz_widget.dart';
import '../widgets/story_text_display.dart';

enum ScreenState { story, quiz, complete }

class StoryScreen extends StatefulWidget {
  final Story story;
  const StoryScreen({super.key, required this.story});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  ScreenState _screenState = ScreenState.story;
  int _currentQuestionIndex = 0;

  void _goToQuiz() {
    context.read<TtsService>().stop();
    setState(() => _screenState = ScreenState.quiz);
  }

  void _nextQuestion() {
    if (_currentQuestionIndex + 1 < widget.story.questions.length) {
      setState(() => _currentQuestionIndex++);
    } else {
      setState(() => _screenState = ScreenState.complete);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0FF),
      body: Column(
        children: [
          _StoryHeader(
            story: widget.story,
            screenState: _screenState,
            currentQuestion: _currentQuestionIndex,
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 380),
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.05, 0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                  child: child,
                ),
              ),
              child: _screenState == ScreenState.story
                  ? _StoryView(
                      key: const ValueKey('story'),
                      story: widget.story,
                      onStartQuiz: _goToQuiz,
                    )
                  : _screenState == ScreenState.quiz
                      ? _QuizView(
                          key: ValueKey('quiz_$_currentQuestionIndex'),
                          story: widget.story,
                          questionIndex: _currentQuestionIndex,
                          onNext: _nextQuestion,
                        )
                      : _CompleteView(
                          key: const ValueKey('complete'),
                          story: widget.story,
                        ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────────────────────────────────────
class _StoryHeader extends StatelessWidget {
  final Story story;
  final ScreenState screenState;
  final int currentQuestion;
  const _StoryHeader({
    required this.story,
    required this.screenState,
    required this.currentQuestion,
  });

  double get _progress {
    if (screenState == ScreenState.story) return 0.08;
    if (screenState == ScreenState.complete) return 1.0;
    return 0.15 + (currentQuestion / story.questions.length) * 0.85;
  }

  String get _label {
    if (screenState == ScreenState.story) return '📖 Reading';
    if (screenState == ScreenState.complete) return '🎉 Complete!';
    return '🧠 Question ${currentQuestion + 1} of ${story.questions.length}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A0533), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<TtsService>().stop();
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withOpacity(0.2), width: 1),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white, size: 17),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.title,
                          style: GoogleFonts.fredoka(
                            fontSize: 19,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          children: [
                            Text(
                              '${story.ageRange} yrs  •  ',
                              style: GoogleFonts.nunito(
                                fontSize: 11,
                                color: Colors.white.withOpacity(0.55),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${story.readingMinutes} min read',
                              style: GoogleFonts.nunito(
                                fontSize: 11,
                                color: Colors.white.withOpacity(0.55),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      story.emoji,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _label,
                              style: GoogleFonts.nunito(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.75),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${(_progress * 100).round()}%',
                              style: GoogleFonts.nunito(
                                fontSize: 12,
                                color: const Color(0xFFFFD93D),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: _progress,
                            minHeight: 8,
                            backgroundColor: Colors.white.withOpacity(0.15),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFFFFD93D)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STORY VIEW
// ─────────────────────────────────────────────────────────────────────────────
class _StoryView extends StatelessWidget {
  final Story story;
  final VoidCallback onStartQuiz;
  const _StoryView({super.key, required this.story, required this.onStartQuiz});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TTS narration button
          NarrationButton(storyText: story.text),

          const SizedBox(height: 14),

          // TTS progress bar
          Consumer<TtsService>(
            builder: (context, tts, _) {
              if (!tts.isPlaying) return const SizedBox.shrink();
              return Column(
                children: [
                  Row(
                    children: [
                      Text(
                        '🔊 Reading aloud…',
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          color: const Color(0xFF7C3AED),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${(tts.progressPercent * 100).round()}%',
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          color: const Color(0xFFFF6B9D),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: tts.progressPercent,
                      minHeight: 6,
                      backgroundColor: Colors.white,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFFF6B9D)),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ).animate().fadeIn();
            },
          ),

          // Moral pill
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF7C3AED).withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: const Color(0xFF7C3AED).withOpacity(0.18), width: 1),
            ),
            child: Row(
              children: [
                const Text('💬', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    story.moral,
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF7C3AED),
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Story text
          StoryTextDisplay(storyText: story.text),

          const SizedBox(height: 22),

          // Start Quiz button
          GestureDetector(
            onTap: onStartQuiz,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD93D), Color(0xFFFF6B9D)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B9D).withOpacity(0.38),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🧠', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                  Text(
                    'Start Quiz  →',
                    style: GoogleFonts.fredoka(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.15),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// QUIZ VIEW
// ─────────────────────────────────────────────────────────────────────────────
class _QuizView extends StatelessWidget {
  final Story story;
  final int questionIndex;
  final VoidCallback onNext;
  const _QuizView({
    super.key,
    required this.story,
    required this.questionIndex,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: QuizWidget(
        question: story.questions[questionIndex],
        onNext: onNext,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// COMPLETE VIEW
// ─────────────────────────────────────────────────────────────────────────────
class _CompleteView extends StatelessWidget {
  final Story story;
  const _CompleteView({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 40),
      child: Column(
        children: [
          // Trophy animation
          Text('🏆', style: const TextStyle(fontSize: 80))
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scaleXY(begin: 0.9, end: 1.1, duration: 900.ms, curve: Curves.easeInOut),

          const SizedBox(height: 16),

          Text(
            'Amazing Job!',
            style: GoogleFonts.fredoka(
              fontSize: 36,
              color: const Color(0xFF7C3AED),
              fontWeight: FontWeight.w500,
            ),
          ).animate().fadeIn(delay: 100.ms).slideY(begin: -0.2),

          const SizedBox(height: 6),

          Text(
            'You finished the story and quiz!',
            style: GoogleFonts.nunito(
              fontSize: 15,
              color: const Color(0xFF4A4A6A),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 180.ms),

          const SizedBox(height: 28),

          // Moral card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD93D), Color(0xFFFF6B9D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6B9D).withOpacity(0.35),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  'The Moral of the Story',
                  style: GoogleFonts.nunito(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(0.8),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  story.moral,
                  style: GoogleFonts.fredoka(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ).animate().fadeIn(delay: 260.ms).scale(delay: 260.ms, begin: const Offset(0.93, 0.93)),

          const SizedBox(height: 22),

          // Stats row
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF7C3AED).withOpacity(0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                _StatItem(emoji: '📖', label: 'Story\nRead', value: '✓'),
                _divider(),
                _StatItem(
                    emoji: '🧠',
                    label: 'Questions\nAnswered',
                    value: '${story.questions.length}'),
                _divider(),
                _StatItem(
                    emoji: '⭐',
                    label: 'Stars\nEarned',
                    value: '+${story.questions.length * 3}'),
              ],
            ),
          ).animate().fadeIn(delay: 340.ms).slideY(begin: 0.1),

          const SizedBox(height: 22),

          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 17),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C3AED), Color(0xFFBB86FC)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7C3AED).withOpacity(0.38),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('📚', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Text(
                    'Explore More Stories',
                    style: GoogleFonts.fredoka(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 420.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 48,
        color: const Color(0xFF7C3AED).withOpacity(0.1),
        margin: const EdgeInsets.symmetric(horizontal: 12),
      );
}

class _StatItem extends StatelessWidget {
  final String emoji, label, value;
  const _StatItem({required this.emoji, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.fredoka(
              fontSize: 20,
              color: const Color(0xFF7C3AED),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 10,
              color: const Color(0xFF9A9AB0),
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
