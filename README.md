# 📚 Peblo Story Buddy

> *Where Stories Come Alive*

A gamified, kid-friendly Flutter app built for [Peblo](https://www.youtube.com/@peblotv) — an edutainment startup reshaping early and middle-grade education through immersive storytelling, AI, and interactive experiences.

---

## Features

###  AI Story Buddy (TTS Narration)
- One-tap narration — children tap the "Listen to Story" button and the story is read aloud using the device's built-in Text-to-Speech engine
- Word-level highlighting — the currently spoken word is highlighted in real-time as the narration plays, helping early readers follow along
- Child-friendly voice — TTS configured for English (India) with a slightly raised pitch and slower rate, perfect for young listeners
- Tap to stop — a single tap toggles narration on and off; narration auto-stops when navigating away


### Top Authors
The **Top Authors** section showcases featured storytellers and helps children discover engaging stories from popular creators.
Users can browse author profiles displayed in a clean, kid-friendly interface and quickly access stories written by their favorite authors.
This feature enhances content discovery, encourages reading exploration, and provides a more personalized storytelling experience through 
an attractive and responsive Material Design layout.

###  Interactive Quiz
- Data-driven questions — each story comes with a set of multiple-choice questions defined in a clean `StoryQuestion` model, making it trivial to add new content
- 4-option MCQ cards — colorful, large-tap-target option tiles (A/B/C/D), designed for small fingers on mid-range Android devices
- Instant visual feedback — correct answers turn green with ✅, incorrect answers turn red with ❌, and the correct answer is always revealed
- Explanation cards — after answering, a friendly explanation helps children understand *why* the answer is correct
- Confetti celebration — correct answers trigger a confetti burst for a dopamine-positive learning experience

### Gamified Star System
- Earn stars for every answer — correct answers: +3 stars, incorrect attempts: +1 star (no child leaves empty-handed)
- Persistent progress — star count is saved locally using `shared_preferences` and survives app restarts
- Always-visible counter — the star count floats in the header on every screen

### Kid-Friendly UI
- Vibrant gradient backgrounds — each story card has its own unique gradient theme
- Smooth animations — powered by `flutter_animate`: card slide-ins, emoji bounces, option tile staggered reveals
- Large, readable text — Google Fonts `Fredoka` (display) and `Nunito` (body) — warm, rounded typefaces children love
- Animated progress bar — shows reading → quiz progression at a glance

---

## Project Structure

```
peblo_story_buddy/
├── lib/
│   ├── main.dart                   # App entry point, providers setup
│   ├── models/
│   │   └── story.dart              # Story, StoryQuestion models + sample data
│   ├── services/
│   │   ├── tts_service.dart        # FlutterTTS wrapper (ChangeNotifier)
│   │   └── score_service.dart      # Star scoring + SharedPreferences persistence
│   ├── screens/
│   │   ├── home_screen.dart        # Story selection carousel
│   │   └── story_screen.dart       # Story reading + quiz flow
│   └── widgets/
│       ├── narration_button.dart   # Animated TTS trigger button
│       ├── story_text_display.dart # Story text with word highlighting
│       ├── quiz_widget.dart        # Full quiz UI with confetti
│       └── star_counter.dart       # Header star display
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml     # TTS + internet permissions
├── assets/
│   └── images/                     # Place any local image assets here
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_tts` | ^4.0.2 | Text-to-speech narration with word-level callbacks |
| `flutter_animate` | ^4.5.0 | Fluid, declarative animations |
| `confetti` | ^0.7.0 | Celebration confetti for correct answers |
| `google_fonts` | ^6.2.1 | Fredoka + Nunito typefaces |
| `provider` | ^6.1.2 | State management (TTS state, score) |
| `shared_preferences` | ^2.2.3 | Persistent star score across sessions |
| `animated_text_kit` | ^4.2.2 | Text animation utilities |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio or VS Code with Flutter extension
- Android device or emulator (API 21+, ideally 3GB RAM to match target audience)

### Installation

```bash
# 1. Clone or unzip the project
cd peblo_story_buddy

# 2. Install dependencies
flutter pub get

# 3. Run on connected Android device
flutter run

# 4. Build release APK
flutter build apk --release
```

### First Run Notes
- TTS requires a TTS engine installed on device.
- Most Android devices ship with Google TTS. If narration doesn't work on an emulator, install Google Text-to-Speech from the Play Store and set it as the default engine in Settings → Accessibility → Text-to-Speech.
- Fonts are fetched from Google Fonts on first launch (internet required). Subsequent runs use the cached version.

---

## Design Decisions

### Target Device: Mid-Range Android (~3GB RAM)
- No heavy assets — all visuals are drawn with Flutter's canvas (gradients, shapes, text). Zero large image files shipped in the APK.
- Efficient state management — Provider (ChangeNotifier) is minimal overhead vs bloc/riverpod for this scale.
- Lazy TTS initialization — TTS engine is initialized once and reused; no per-story overhead.
- `const` constructors everywhere — reduces rebuild cost in deeply nested widget trees.

### Child-Safe UX
- Portrait-only orientation locked (no accidental landscape mode)
- All tap targets are ≥48dp (Material accessibility minimum)
- No external links, ads, or sign-up flows in the core experience
- Encouraging feedback even on wrong answers — avoids shame-based learning

### Content Architecture
Stories and questions are defined as plain Dart constants in `lib/models/story.dart`. Adding a new story requires zero changes to any widget or service — just append to the `sampleStories` list.

---

## Adding New Stories

Open `lib/models/story.dart` and add a new `Story` to `sampleStories`:

```dart
Story(
  id: 'my_new_story',
  title: 'The Clever Crow',
  emoji: '🐦',
  backgroundGradientStart: '#2ECC71',
  backgroundGradientEnd: '#27AE60',
  moral: 'Where there is a will, there is a way! 💧',
  text: '''Once upon a time...''',
  questions: [
    StoryQuestion(
      question: 'How did the crow drink water?',
      emoji: '🤔',
      options: ['Broke the pot', 'Asked for help', 'Dropped pebbles in', 'Waited for rain'],
      correctIndex: 2,
      explanation: 'The clever crow dropped pebbles to raise the water level!',
    ),
  ],
),
```

---

### Sreenshots-
## Splash Screen
(assets/images/splash_screen.png)
## Home Screen
(assets/images/home_screen.png)

## score_card Screen
(assets/images/score_card.png)

## Quiz Screen 
(assets/images/quiz_screen.png)
(assets/images/quiz1.png)
(assets/images/quiz2.png)
(assets/images/quiz3.png)



## Future Work / Possible Extensions

- [ ] AI-generated follow-up questions using Claude API in the artifact
- [ ] Multiple language support (Hindi, Tamil, Telugu) with language-specific TTS voices
- [ ] Progress tracking per story — record which stories are complete
- [ ] Avatar/character system — child earns a character avatar as stars accumulate
- [ ] Parent dashboard — reading time, quiz scores, stars earned
- [ ] Offline-first — bundle fonts locally for zero-internet use
- Authentication - login and sign up using firebase authentication 

---

## 🎨 Brand Colors

| Name | Hex | Usage |
|---|---|---|
| Peblo Purple | `#6C63FF` | Primary buttons, highlights |
| Story Pink | `#FF6B9D` | Accent, progress, CTAs |
| Sun Yellow | `#FFD93D` | Stars, quiz start button |
| Coral Red | `#FF6B6B` | Option A color |
| Teal | `#4ECDC4` | Option B color |
| Deep Purple | `#9B59B6` | Card gradient start |

---

##  License

Built for the Peblo engineering assessment. All story content is original and created for this project.

---

*Made with ❤️ for curious children everywhere.*
