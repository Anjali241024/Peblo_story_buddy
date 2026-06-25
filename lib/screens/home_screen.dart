import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/story.dart';
import '../services/score_service.dart';
import 'story_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedCategory = 0;
  final ScrollController _scrollController = ScrollController();
  bool _headerCollapsed = false;

  static const List<Map<String, dynamic>> _categories = [
    {'label': 'All', 'icon': Icons.auto_stories_rounded},
    {'label': 'Adventure', 'icon': Icons.explore_rounded},
    {'label': 'Animals', 'icon': Icons.pets_rounded},
    {'label': 'Friendship', 'icon': Icons.favorite_rounded},
    {'label': 'Magic', 'icon': Icons.auto_fix_high_rounded},
    {'label': 'History', 'icon': Icons.history_edu_rounded},
  ];

  // Top authors (swap imagePaths with real asset paths)
  static const List<Map<String, String>> _authors = [
    {'name': 'La M.',    'imagePath': 'assets/images/authors/author1.png', 'stories': '12'},
    {'name': 'Kento R.', 'imagePath': 'assets/images/authors/author2.png', 'stories': '8'},
    {'name': 'Mia S.',   'imagePath': 'assets/images/authors/author3.png', 'stories': '15'},
    {'name': 'Ti M.',    'imagePath': 'assets/images/authors/author4.png', 'stories': '6'},
  ];

  List<Story> get _filteredStories {
    if (_selectedCategory == 0) return sampleStories;
    final tag = _categories[_selectedCategory]['label'] as String;
    return sampleStories.where((s) => s.tags.contains(tag)).toList();
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final collapsed = _scrollController.offset > 60;
      if (collapsed != _headerCollapsed) {
        setState(() => _headerCollapsed = collapsed);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final score = context.watch<ScoreService>();

    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF6),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── STICKY APP BAR ────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 0,
            backgroundColor: const Color(0xFFF0FAF6),
            elevation: 0,
            titleSpacing: 0,
            title: _TopBar(score: score, collapsed: _headerCollapsed),
          ),

          // ── WELCOME HERO ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _WelcomeHero(score: score)
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.08, curve: Curves.easeOut),
          ),

          // ── RECOMMENDATIONS ROW ───────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Recommendations',
              onSeeAll: () {},
            ).animate().fadeIn(delay: 100.ms),
          ),

          SliverToBoxAdapter(
            child: _RecommendationsRow()
                .animate()
                .fadeIn(delay: 150.ms)
                .slideX(begin: 0.05, curve: Curves.easeOut),
          ),

          // ── TOP AUTHORS ────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Top Authors',
              onSeeAll: () {},
            ).animate().fadeIn(delay: 200.ms),
          ),

          SliverToBoxAdapter(
            child: _AuthorsRow(authors: _authors)
                .animate()
                .fadeIn(delay: 240.ms),
          ),

          // ── CATEGORIES + GRID ─────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Categories',
              onSeeAll: null,
            ).animate().fadeIn(delay: 280.ms),
          ),

          SliverToBoxAdapter(
            child: _CategoryChips(
              categories: _categories,
              selected: _selectedCategory,
              onSelect: (i) => setState(() => _selectedCategory = i),
            ).animate().fadeIn(delay: 300.ms),
          ),

          // ── STORY GRID ────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                  final stories = _filteredStories;
                  if (i >= stories.length) return null;
                  return _StoryCard(
                    story: stories[i],
                    index: i,
                  ).animate().fadeIn(delay: Duration(milliseconds: 60 * i)).scale(
                    begin: const Offset(0.92, 0.92),
                    delay: Duration(milliseconds: 60 * i),
                    curve: Curves.easeOut,
                  );
                },
                childCount: _filteredStories.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
            ),
          ),
        ],
      ),

      // ── FLOATING NAV BAR ──────────────────────────────────────────
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomNav(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TOP BAR
// ─────────────────────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  final ScoreService score;
  final bool collapsed;
  const _TopBar({required this.score, required this.collapsed});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0FAF6),
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      height: 56,
      child: Row(
        children: [
          // Logo + App name
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                colors: [Color(0xFF56C596), Color(0xFF3AAFA9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: Colors.white,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'Peblo Story Buddy',
            style: GoogleFonts.nunito(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1A2B3C),
            ),
          ),
          const Spacer(),
          // Star score badge
          _ScoreBadge(stars: score.stars),
          const SizedBox(width: 10),
          // Notification bell
          _IconBtn(
            icon: Icons.notifications_none_rounded,
            onTap: () {},
            badge: true,
          ),
        ],
      ),
    );
  }
}

class _ScoreBadge extends StatelessWidget {
  final int stars;
  const _ScoreBadge({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3D0),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFD93D).withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Color(0xFFFFB800), size: 16),
          const SizedBox(width: 4),
          Text(
            '$stars',
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1A2B3C),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool badge;
  const _IconBtn({required this.icon, required this.onTap, this.badge = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: const Color(0xFF4A5568), size: 20),
          ),
          if (badge)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF5A5F),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// WELCOME HERO
// ─────────────────────────────────────────────────────────────────────────────
class _WelcomeHero extends StatelessWidget {
  final ScoreService score;
  const _WelcomeHero({required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF56C596), Color(0xFF3AAFA9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF56C596).withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Reader! 👋',
                  style: GoogleFonts.nunito(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'What will you\ndiscover today?',
                  style: GoogleFonts.nunito(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                // Search bar inside hero
                _HeroSearch(),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Illustration placeholder — swap with Image.asset
          _HeroIllustration(),
        ],
      ),
    );
  }
}

class _HeroSearch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.search_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              'Search stories…',
              style: GoogleFonts.nunito(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Swap Image.network with Image.asset once you have the asset
    // e.g.: Image.asset('assets/images/hero_character.png', width: 110, height: 110, fit: BoxFit.contain)
    return Container(
      width: 100,
      height: 110,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 44),
          const SizedBox(height: 6),
          Text(
            'Replace with\nyour image',
            style: GoogleFonts.nunito(
              fontSize: 9,
              color: Colors.white.withValues(alpha: 0.7),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          // USAGE: Replace this entire Container with:
          // Image.asset(
          //   'assets/images/hero_character.png',
          //   width: 100, height: 110, fit: BoxFit.contain,
          // )
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION HEADER
// ─────────────────────────────────────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;
  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.nunito(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF1A2B3C),
            ),
          ),
          const Spacer(),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                children: [
                  Text(
                    'View All',
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF56C596),
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 11,
                    color: Color(0xFF56C596),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// RECOMMENDATIONS ROW (horizontal scroll, large book cards)
// ─────────────────────────────────────────────────────────────────────────────
class _RecommendationsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stories = sampleStories.take(5).toList();
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: stories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (ctx, i) => _RecommendCard(story: stories[i], index: i),
      ),
    );
  }
}

// Predefined cover gradients for recommendation cards
final List<List<Color>> _coverGradients = [
  [const Color(0xFF6C63FF), const Color(0xFF48CAE4)],
  [const Color(0xFFFF6B6B), const Color(0xFFFFD93D)],
  [const Color(0xFF56C596), const Color(0xFF3AAFA9)],
  [const Color(0xFFFF9A9E), const Color(0xFFFECFEF)],
  [const Color(0xFF4FACFE), const Color(0xFF00F2FE)],
];

class _RecommendCard extends StatelessWidget {
  final Story story;
  final int index;
  const _RecommendCard({required this.story, required this.index});

  @override
  Widget build(BuildContext context) {
    final grad = _coverGradients[index % _coverGradients.length];
    return GestureDetector(
      onTap: () => _openStory(context, story),
      child: SizedBox(
        width: 130,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book cover — replace with Image.asset
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    colors: grad,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: grad[0].withValues(alpha: 0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // USAGE: Replace this Stack child with:
                    // ClipRRect(
                    //   borderRadius: BorderRadius.circular(18),
                    //   child: Image.asset(
                    //     story.coverImagePath,  // add this field to your Story model
                    //     fit: BoxFit.cover,
                    //     width: double.infinity,
                    //     height: double.infinity,
                    //   ),
                    // )
                    Center(
                      child: Icon(
                        Icons.auto_stories_rounded,
                        color: Colors.white.withValues(alpha: 0.6),
                        size: 48,
                      ),
                    ),
                    // Rating badge
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded,
                                color: Color(0xFFFFB800), size: 11),
                            const SizedBox(width: 2),
                            Text(
                              '${story.questions.length + 4}.${index % 10}',
                              style: GoogleFonts.nunito(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF1A2B3C),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Play button overlay
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Color(0xFF3AAFA9),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              story.title,
              style: GoogleFonts.nunito(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF1A2B3C),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.menu_book_outlined,
                    size: 11, color: Color(0xFF9BA8B5)),
                const SizedBox(width: 3),
                Text(
                  '${story.questions.length * 2} min read',
                  style: GoogleFonts.nunito(
                    fontSize: 11,
                    color: const Color(0xFF9BA8B5),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TOP AUTHORS ROW
// ─────────────────────────────────────────────────────────────────────────────
class _AuthorsRow extends StatelessWidget {
  final List<Map<String, String>> authors;
  const _AuthorsRow({required this.authors});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: authors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (ctx, i) => _AuthorChip(author: authors[i]),
      ),
    );
  }
}

class _AuthorChip extends StatelessWidget {
  final Map<String, String> author;
  const _AuthorChip({required this.author});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF56C596),
              width: 2.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF56C596).withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipOval(
            child: _AuthorAvatar(imagePath: author['imagePath']!),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          author['name']!,
          style: GoogleFonts.nunito(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF4A5568),
          ),
        ),
      ],
    );
  }
}

/// Replace the Icon fallback with Image.asset once your assets are ready.
class _AuthorAvatar extends StatelessWidget {
  final String imagePath;
  const _AuthorAvatar({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    // USAGE: Replace this with:
    // Image.asset(imagePath, fit: BoxFit.cover, width: 54, height: 54)
    return Container(
      color: const Color(0xFFE8F5F0),
      child: const Center(
        child: Icon(Icons.person_rounded, color: Color(0xFF56C596), size: 28),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CATEGORY CHIPS
// ─────────────────────────────────────────────────────────────────────────────
class _CategoryChips extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final int selected;
  final ValueChanged<int> onSelect;
  const _CategoryChips({
    required this.categories,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final cat = categories[i];
          final isSelected = selected == i;
          return GestureDetector(
            onTap: () => onSelect(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF56C596) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  if (isSelected)
                    BoxShadow(
                      color: const Color(0xFF56C596).withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  else
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat['icon'] as IconData,
                    size: 14,
                    color: isSelected ? Colors.white : const Color(0xFF9BA8B5),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cat['label'] as String,
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: isSelected ? Colors.white : const Color(0xFF4A5568),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STORY CARD (grid)
// ─────────────────────────────────────────────────────────────────────────────
final List<List<Color>> _cardGradients = [
  [const Color(0xFF6C63FF), const Color(0xFF3FA7D6)],
  [const Color(0xFFFF6B6B), const Color(0xFFFF8E53)],
  [const Color(0xFF1ABC9C), const Color(0xFF16A085)],
  [const Color(0xFFFF6B9D), const Color(0xFFE040FB)],
  [const Color(0xFF4FACFE), const Color(0xFF00F2FE)],
  [const Color(0xFFFFD93D), const Color(0xFFFF8E53)],
];

class _StoryCard extends StatelessWidget {
  final Story story;
  final int index;
  const _StoryCard({required this.story, required this.index});

  @override
  Widget build(BuildContext context) {
    final grad = _cardGradients[index % _cardGradients.length];

    return GestureDetector(
      onTap: () => _openStory(context, story),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image area
            Expanded(
              flex: 6,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // USAGE: Replace this Container with:
                    // Image.asset(
                    //   story.coverImagePath,
                    //   fit: BoxFit.cover,
                    // )
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: grad,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.auto_stories_rounded,
                          color: Colors.white.withValues(alpha: 0.5),
                          size: 48,
                        ),
                      ),
                    ),
                    // Level badge
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.bar_chart_rounded,
                              size: 10,
                              color: grad[0],
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'Level ${(index % 3) + 1}',
                              style: GoogleFonts.nunito(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: grad[0],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bookmark button
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.bookmark_border_rounded,
                          size: 16,
                          color: Color(0xFF9BA8B5),
                        ),
                      ),
                    ),
                    // Play button
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () => _openStory(context, story),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.play_arrow_rounded,
                            color: grad[0],
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Info area
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title,
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF1A2B3C),
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        // XP badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3D0),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded,
                                  size: 10, color: Color(0xFFFFB800)),
                              const SizedBox(width: 2),
                              Text(
                                '${story.questions.length * 3} pts',
                                style: GoogleFonts.nunito(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFFD4860E),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.timer_outlined,
                            size: 11, color: Color(0xFF9BA8B5)),
                        const SizedBox(width: 2),
                        Text(
                          '${story.questions.length * 2}m',
                          style: GoogleFonts.nunito(
                            fontSize: 10,
                            color: const Color(0xFF9BA8B5),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────────────────────────────────────
class _BottomNav extends StatefulWidget {
  @override
  State<_BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<_BottomNav> {
  int _current = 0;

  static const _items = [
    {'icon': Icons.home_rounded, 'label': 'Home'},
    {'icon': Icons.explore_outlined, 'label': 'Explore'},
    {'icon': Icons.library_books_rounded, 'label': 'Library'},
    {'icon': Icons.person_rounded, 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          final item = _items[i];
          final isActive = _current == i;
          return GestureDetector(
            onTap: () => setState(() => _current = i),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 60,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFF56C596).withValues(alpha: 0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: 22,
                        color: isActive
                            ? const Color(0xFF56C596)
                            : const Color(0xFFB0BEC5),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['label'] as String,
                      style: GoogleFonts.nunito(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isActive
                            ? const Color(0xFF56C596)
                            : const Color(0xFFB0BEC5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// NAVIGATION HELPER
// ─────────────────────────────────────────────────────────────────────────────
void _openStory(BuildContext context, Story story) {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (_, animation, __) => StoryScreen(story: story),
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 380),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// HOW TO ADD YOUR IMAGES
// ─────────────────────────────────────────────────────────────────────────────
// 1. Add image files to your project:
//      assets/images/covers/story1.png, story2.png, ...
//      assets/images/authors/author1.png, author2.png, ...
//      assets/images/hero_character.png
//
// 2. Register in pubspec.yaml:
//      flutter:
//        assets:
//          - assets/images/covers/
//          - assets/images/authors/
//          - assets/images/hero_character.png
//
// 3. Add `coverImagePath` field to your Story model:
//      final String coverImagePath;
//
// 4. Replace all _AuthorAvatar and story cover placeholder Containers
//    with the actual Image.asset() calls (search for "USAGE:" comments).